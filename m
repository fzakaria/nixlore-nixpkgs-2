From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioshelly: 0.6.1 -> 0.6.2
Date: Sat, 03 Apr 2021 13:27:56 +0000
Message-ID: <118401.c812865633@nixpkgs.nixlore.dev>
In-Reply-To: <118401@nixpkgs.nixlore.dev>
References: <118401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118401#issuecomment-812865633
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED tests/components/shelly/test_config_flow.py::test_form[pyloop] - Asser...
FAILED tests/components/shelly/test_config_flow.py::test_title_without_name[pyloop]
FAILED tests/components/shelly/test_config_flow.py::test_form_auth[pyloop] - ...
FAILED tests/components/shelly/test_config_flow.py::test_form_errors_test_connection[pyloop-error0]
FAILED tests/components/shelly/test_config_flow.py::test_user_setup_ignored_device[pyloop]
FAILED tests/components/shelly/test_config_flow.py::test_form_auth_errors_test_connection[pyloop-error0]
FAILED tests/components/shelly/test_config_flow.py::test_form_auth_errors_test_connection[pyloop-error1]
FAILED tests/components/shelly/test_config_flow.py::test_form_auth_errors_test_connection[pyloop-error2]
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf[pyloop] - A...
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device[pyloop]
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_error[pyloop-error0]
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_error[pyloop-error1]
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_confirm_error[pyloop-error0]
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_confirm_auth_error[pyloop]
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_require_auth[pyloop]
```

https://gist.github.com/mweinelt/340848986c8c9dac526c0f3b24c77aef

Tries to join a multicast group and fails with OSError. Likely not possible in the sandbox.
