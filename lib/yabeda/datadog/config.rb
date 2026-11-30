# frozen_string_literal: true

require "anyway"

module Yabeda
  module Datadog
    # = Describes all config variables
    class Config < Anyway::Config
      env_prefix :yabeda_datadog
      config_name :yabeda_datadog
      attr_config :api_key,
                  :app_key,
                  agent_host: "localhost",
                  agent_port: 8125,
                  batch_size: 10,
                  queue_size: 1000,
                  num_threads: 2,
                  drop_when_queue_full: false,
                  log_level: Logger::INFO

      # Implement predicate method from AnywayConfig 2.x to support AnywayConfig 1.x users
      alias drop_when_queue_full? drop_when_queue_full unless instance_methods.include?(:drop_when_queue_full?)
    end
  end
end
