From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: 217 -> 234
Date: Wed, 11 Aug 2021 22:47:36 +0000
Message-ID: <133485.c897210558@nixpkgs.nixlore.dev>
In-Reply-To: <133485@nixpkgs.nixlore.dev>
References: <133485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133485#issuecomment-897210558
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS x86_64:

```
builder for '/nix/store/zs65kddxy08l67nkdkcy01h30xvfysnw-cantoolz-3.7.0.drv' failed with exit code 1; last 10 log lines:
      File "/build/source/cantoolz/modules/io/hw_TCP2CAN.py", line 80, in handle
        self.selfx.set_error_text('TCPClient: recv response error:' + str(e))
    AttributeError: 'CustomTCPClient' object has no attribute 'selfx'

      warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/modules/test_hw_tcp2can.py::TestTCP2CAN::test_server - Assertion...
  ====== 1 failed, 26 passed, 1 deselected, 3 warnings in 159.70s (0:02:39) ======
```

...wonder if this is a flaky test.
