From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Thu, 01 Jun 2023 21:42:42 +0000
Message-ID: <235466.c1572827652@nixpkgs.nixlore.dev>
In-Reply-To: <235466@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#issuecomment-1572827652
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO:

Fixup semgrep-core

```
λ ./result/bin/semgrep scan --metrics off --lang yaml --config 'r/generic.unicode.security.bidi.contains-bidirectional-characters'
               
               
┌─────────────┐
│ Scan Status │
└─────────────┘
  Scanning 35542 files tracked by git with 1 Code rule:
  Scanning 1237 files.
  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0% -:--:--                                                                                                                        
[Errno 13] Permission denied: '/nix/store/cwkvhrqk62b6qs2lg02yy0n4h5pld9g7-semgrep-1.24.1/lib/python3.10/site-packages/semgrep/bin/semgrep-core'
Traceback (most recent call last):
  File "/nix/store/cwkvhrqk62b6qs2lg02yy0n4h5pld9g7-semgrep-1.24.1/lib/python3.10/site-packages/semgrep/commands/wrapper.py", line 35, in wrapper
    func(*args, **kwargs)
  File "/nix/store/cwkvhrqk62b6qs2lg02yy0n4h5pld9g7-semgrep-1.24.1/lib/python3.10/site-packages/semgrep/commands/scan.py", line 907, in scan
# ...
```

I thought I'd get the ball rolling on the PR so someone can help me with the fetchpypi bit.
