From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] home-assistant: 2021.8.8 -> 2021.9.6
Date: Thu, 16 Sep 2021 02:24:13 +0000
Message-ID: <138025.c920524359@nixpkgs.nixlore.dev>
In-Reply-To: <138025@nixpkgs.nixlore.dev>
References: <138025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138025#issuecomment-920524359
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff You pushed a hass-nabucasa update that wasn't due yet and caused lots of test errors. I dropped it.

```
=========================== short test summary info ============================
FAILED tests/test_bootstrap.py::test_setup_hass_invalid_yaml[pyloop] - Assert...
FAILED tests/test_bootstrap.py::test_setup_hass_safe_mode[pyloop] - Assertion...
FAILED tests/test_bootstrap.py::test_setup_hass_invalid_core_config[pyloop]
FAILED tests/test_bootstrap.py::test_setup_safe_mode_if_no_frontend[pyloop]
FAILED tests/helpers/test_config_entry_flow.py::test_webhook_create_cloudhook[pyloop]
FAILED tests/components/cloud/test_client.py::test_handler_alexa[pyloop] - As...
FAILED tests/components/cloud/test_binary_sensor.py::test_remote_connection_sensor[pyloop]
FAILED tests/components/cloud/test_init.py::test_constructor_loads_info_from_config[pyloop]
FAILED tests/components/cloud/test_client.py::test_handler_google_actions[pyloop]
FAILED tests/components/cloud/test_client.py::test_webhook_msg[pyloop] - Attr...
FAILED tests/components/cloud/test_init.py::test_setup_existing_cloud_user[pyloop]
FAILED tests/components/cloud/test_client.py::test_set_username[pyloop] - Typ...
FAILED tests/components/cloud/test_client.py::test_login_recovers_bad_internet[pyloop]
FAILED tests/components/netatmo/test_init.py::test_setup_with_cloud[pyloop]
FAILED tests/components/netatmo/test_init.py::test_setup_with_cloudhook[pyloop]
FAILED tests/components/safe_mode/test_init.py::test_works[pyloop] - assert F...
ERROR tests/components/cloud/test_http_api.py::test_google_actions_sync[pyloop]
ERROR tests/components/cloud/test_client.py::test_handler_alexa_disabled[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_google_actions_sync_fails[pyloop]
ERROR tests/components/cloud/test_init.py::test_remote_services[pyloop] - Ass...
ERROR tests/components/cloud/test_http_api.py::test_login_view[pyloop] - Asse...
ERROR tests/components/cloud/test_client.py::test_handler_google_actions_disabled[pyloop]
ERROR tests/components/cloud/test_google_config.py::test_google_entity_registry_sync[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_login_view_random_exception[pyloop]
ERROR tests/components/cloud/test_init.py::test_startup_shutdown_events[pyloop]
ERROR tests/components/cloud/test_alexa_config.py::test_alexa_entity_registry_sync[pyloop]
ERROR tests/components/cloud/test_google_config.py::test_sync_google_when_started[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_login_view_invalid_json[pyloop]
ERROR tests/components/cloud/test_google_config.py::test_sync_google_on_home_assistant_start[pyloop]
ERROR tests/components/cloud/test_client.py::test_google_config_expose_entity[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_login_view_invalid_schema[pyloop]
ERROR tests/components/cloud/test_alexa_config.py::test_enabled_requires_valid_sub[pyloop]
ERROR tests/components/cloud/test_client.py::test_google_config_should_2fa[pyloop]
ERROR tests/components/cloud/test_init.py::test_on_connect[pyloop] - Assertio...
ERROR tests/components/cloud/test_http_api.py::test_login_view_request_timeout[pyloop]
ERROR tests/components/cloud/test_google_config.py::test_enabled_requires_valid_sub[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_login_view_invalid_credentials[pyloop]
ERROR tests/components/cloud/test_init.py::test_remote_ui_url[pyloop] - Asser...
ERROR tests/components/cloud/test_http_api.py::test_login_view_unknown_error[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_logout_view[pyloop] - Ass...
ERROR tests/components/cloud/test_http_api.py::test_logout_view_request_timeout[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_logout_view_unknown_error[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_register_view[pyloop] - A...
ERROR tests/components/cloud/test_http_api.py::test_register_view_bad_data[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_register_view_request_timeout[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_register_view_unknown_error[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_forgot_password_view[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_forgot_password_view_bad_data[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_forgot_password_view_request_timeout[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_forgot_password_view_unknown_error[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_forgot_password_view_aiohttp_error[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_resend_confirm_view[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_resend_confirm_view_bad_data[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_resend_confirm_view_request_timeout[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_resend_confirm_view_unknown_error[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_status[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_status_not_logged_in[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_subscription_reconnect[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_subscription_no_reconnect_if_connected[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_subscription_no_reconnect_if_expired[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_subscription_fail[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_subscription_not_logged_in[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_update_preferences[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_update_preferences_require_relink[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_websocket_update_preferences_no_token[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enabling_webhook[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_disabling_webhook[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enabling_remote[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_disabling_remote[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enabling_remote_trusted_networks_local4[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enabling_remote_trusted_networks_local6[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enabling_remote_trusted_networks_other[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_list_google_entities[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_update_google_entity[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enabling_remote_trusted_proxies_local4[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enabling_remote_trusted_proxies_local6[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_list_alexa_entities[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_update_alexa_entity[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_sync_alexa_entities_timeout[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_sync_alexa_entities_no_token[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_enable_alexa_state_report_fail[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_thingtalk_convert[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_thingtalk_convert_timeout[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_thingtalk_convert_internal[pyloop]
ERROR tests/components/cloud/test_http_api.py::test_tts_info[pyloop] - Assert...
= 16 failed, 13850 passed, 11 skipped, 2 xfailed, 3081 warnings, 69 errors in 897.83s (0:14:57) =
```
