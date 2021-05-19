From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: Enable cloud support using ACLK-NG
Date: Wed, 19 May 2021 18:46:04 +0000
Message-ID: <123709.c844374174@nixpkgs.nixlore.dev>
In-Reply-To: <123709@nixpkgs.nixlore.dev>
References: <123709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123709#issuecomment-844374174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123709` at 717a372c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- netdata
- tests.trivial

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/netdata/default.nix:90:5:
```
   |
90 |     maintainers = [ ];
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/system/netdata/default.nix:11:3:
```
   |
11 | , fetchpatch
   |   ^
```
--------

Result of `nixpkgs-review pr 123709` at ae0c2693 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- netdata
