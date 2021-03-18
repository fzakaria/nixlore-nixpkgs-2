From: "AlexeyRaga" <AlexeyRaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore: add x86_64-darwin to supported platforms
Date: Thu, 18 Mar 2021 03:25:41 +0000
Message-ID: <116689.c801590137@nixpkgs.nixlore.dev>
In-Reply-To: <116689@nixpkgs.nixlore.dev>
References: <116689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116689#issuecomment-801590137
X-GitHub-Login: AlexeyRaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-shell -p eventstore
these derivations will be built:
  /nix/store/0m7a8xyx9b44hnzbyc32gbcgflrfcq2y-EventStore-5.0.8.drv
these paths will be fetched (194.97 MiB download, 564.37 MiB unpacked):
...
Starting test execution, please wait...
...
Test Run Successful.
Total tests: 1598
     Passed: 1565
    Skipped: 13
 Total time: 2.0714 Minutes
...


[nix-shell:~]$ eventstored --version
EventStore version 0.0.0.0 (Unknown/Unknown, Unknown)
```
