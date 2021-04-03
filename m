From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: 3.12.1 -> 3.13
Date: Sat, 03 Apr 2021 00:02:50 +0000
Message-ID: <118371.c812759910@nixpkgs.nixlore.dev>
In-Reply-To: <118371@nixpkgs.nixlore.dev>
References: <118371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118371#issuecomment-812759910
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118371` at 62f30a0b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rss2email

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/networking/feedreaders/rss2email/default.nix:40:0:
```
   |
40 |     description = "A tool that converts RSS/Atom newsfeeds to email";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/feedreaders/rss2email/default.nix:1:29:
```
  |
1 | { pythonPackages, fetchurl, fetchpatch, lib, nixosTests }:
  |                             ^
```
--------

Result of `nixpkgs-review pr 118371` at 31bbd741 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rss2email
