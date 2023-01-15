From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.yolink-api: 0.1.5 -> 0.2.4
Date: Sun, 15 Jan 2023 09:48:32 +0000
Message-ID: <209222.c1383105355@nixpkgs.nixlore.dev>
In-Reply-To: <209222@nixpkgs.nixlore.dev>
References: <209222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209222#issuecomment-1383105355
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 209222` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant-component-tests.yolink
- python311Packages.yolink-api

  1 package built:

- python310Packages.yolink-api
```bash
error: builder for '/nix/store/4yphgwy5y7x1wzijq9h4j7qvc2j9w13s-homeassistant-test-yolink-2023.1.4.drv' failed with exit code 1;
       last 10 log lines:
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/components/yolink/test_config_flow.py::test_abort_if_no_configuration - homeassistant.data_entry_flow.UnknownHandler
       > FAILED tests/components/yolink/test_config_flow.py::test_abort_if_existing_entry - homeassistant.data_entry_flow.UnknownHandler
       > FAILED tests/components/yolink/test_config_flow.py::test_full_flow - assert False
       > FAILED tests/components/yolink/test_config_flow.py::test_abort_if_authorization_timeout - assert False
       > FAILED tests/components/yolink/test_config_flow.py::test_reauthentication - ValueError: No application_credentials platform for yolink
[...]
```
