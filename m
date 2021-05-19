From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.30.1 -> 1.31.0
Date: Wed, 19 May 2021 18:49:53 +0000
Message-ID: <123707.c844376649@nixpkgs.nixlore.dev>
In-Reply-To: <123707@nixpkgs.nixlore.dev>
References: <123707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123707#issuecomment-844376649
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123707` at b3816eec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- netdata
- tests.trivial

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/system/netdata/default.nix:11:3:
```
   |
11 | , fetchpatch
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/netdata/default.nix:87:5:
```
   |
87 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 123707` at d2e04286 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- netdata
