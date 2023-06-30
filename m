From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.ruuvitag-ble: 0.1.1 -> 0.1.2, python311Packages.bluetooth-data-tools: 0.4.0 -> 1.0.0
Date: Fri, 30 Jun 2023 06:44:28 +0000
Message-ID: <236415.c1614203754@nixpkgs.nixlore.dev>
In-Reply-To: <236415@nixpkgs.nixlore.dev>
References: <236415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236415#issuecomment-1614203754
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure looks unrelated:
```bash
error: builder for '/nix/store/336hc19a6zd8d40n8dgrx1zyk27g049w-homeassistant-test-google_assistant-2023.6.3.drv' failed with exit code 1;
       last 10 log lines:
       > <frozen abc>:106
       >   <frozen abc>:106: DeprecationWarning: Inheritance class HomeAssistantApplication from web.Application is discouraged
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > --------------------------- snapshot report summary ----------------------------
       >
       > =========================== short test summary info ============================
       > FAILED tests/components/google_assistant/test_smart_home.py::test_execute_times_out[False-False-brightness0-value0] - IndexError: list index out of range
       > =================== 1 failed, 178 passed, 1 warning in 5.42s ===================

```
