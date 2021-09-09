From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ospd: init at 21.4.3
Date: Thu, 09 Sep 2021 21:28:02 +0000
Message-ID: <137034.c916449542@nixpkgs.nixlore.dev>
In-Reply-To: <137034@nixpkgs.nixlore.dev>
References: <137034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137034#issuecomment-916449542
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/206zl5l3p28cgwazkr0306jp54p3wdb6-python3.8-ospd-21.4.3.drv' failed with exit code 1; last 10 log lines:
          shared_element = Element('shared')
  >       shared_element.text = cls._get_memory(memory.shared, unit)
  E       AttributeError: 'pmem' object has no attribute 'shared'
  
  ospd/command/command.py:659: AttributeError
  =========================== short test summary info ============================
  FAILED tests/command/test_commands.py::GetMemoryUsageTestCase::test_with_main_process_only
  FAILED tests/command/test_commands.py::GetMemoryUsageTestCase::test_with_subprocess
  FAILED tests/command/test_commands.py::GetMemoryUsageTestCase::test_with_subsubprocess
  ======================== 3 failed, 164 passed in 29.59s ========================
```
