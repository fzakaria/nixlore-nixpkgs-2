From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.9.1 -> 0.9.2
Date: Fri, 26 Mar 2021 14:01:03 +0000
Message-ID: <117694.c808243460@nixpkgs.nixlore.dev>
In-Reply-To: <117694@nixpkgs.nixlore.dev>
References: <117694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117694#issuecomment-808243460
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117694` at eafe38db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xh

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/xh/default.nix:24:3:
```
   |
24 |   checkFlagsArray = [ "--skip=basic_options" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 117694` at eafe38db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xh

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/xh/default.nix:24:3:
```
   |
24 |   checkFlagsArray = [ "--skip=basic_options" ];
   |   ^
```
