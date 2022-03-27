From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] python3Packages.hacking: disable only failing tests
Date: Sun, 27 Mar 2022 18:32:10 +0000
Message-ID: <165941.c1079990256@nixpkgs.nixlore.dev>
In-Reply-To: <165941@nixpkgs.nixlore.dev>
References: <165941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165941#issuecomment-1079990256
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

```text
> nix-shell -p python39Packages.hacking

======
Totals
======
Ran: 219 tests in 26.9267 sec.
 - Passed: 217
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 99.8246 sec.

==============
Worker Balance
==============
 - Worker 0 (55 tests) => 0:00:23.890923
 - Worker 1 (55 tests) => 0:00:24.503267
 - Worker 2 (55 tests) => 0:00:24.730352
 - Worker 3 (54 tests) => 0:00:26.872954

builder for '/nix/store/4br97ihhz94dmchk3v86865mk24magq4-python3.9-hacking-4.1.0.drv' failed with exit code 1
error: build of '/nix/store/4br97ihhz94dmchk3v86865mk24magq4-python3.9-hacking-4.1.0.drv' failed

> nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.16, channels(root): "home-manager-21.11, mypkgs, nixos-21.11.336646.d2caa937753, nur, unstable-22.05pre363214.1d08ea2bd83", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
