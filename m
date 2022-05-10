From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] Twisted backport
Date: Tue, 10 May 2022 23:02:03 +0000
Message-ID: <172329.c1122993817@nixpkgs.nixlore.dev>
In-Reply-To: <172329@nixpkgs.nixlore.dev>
References: <172329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172329#issuecomment-1122993817
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64 & macos 10.15:

```
builder for '/nix/store/8hlilp0pfm8zrfid4vllifndyg8glbc8-python3.9-txtorcon-21.1.0.drv' failed with exit code 1; last 10 log lines:
      return self.suiteFactory([self.findByName(name, recurse=recurse)])
    File "/nix/store/w6jnkqzq2z7q1l3hwi1dfq45dh31wnn5-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/trial/runner.py", line 492, in findByName
      raise AttributeError(f"{name} does not exist.")
  builtins.AttributeError: test.test_web.WebAgentTests.test_socks_agent_unix does not exist.
  
  test.test_web.WebAgentTests.test_socks_agent_unix
  -------------------------------------------------------------------------------
  Ran 680 tests in 1.588s
  
  FAILED (errors=680)
```
