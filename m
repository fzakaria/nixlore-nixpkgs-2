From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: 0.41.0 -> 0.46.0
Date: Wed, 28 Apr 2021 05:49:00 +0000
Message-ID: <120980.c828163206@nixpkgs.nixlore.dev>
In-Reply-To: <120980@nixpkgs.nixlore.dev>
References: <120980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120980#issuecomment-828163206
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120980` at ab9c6c95 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eksctl

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/admin/eksctl/default.nix:20:3:
```
   |
20 |   buildFlags = [ "-tags netgo" "-tags release" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 120980` at ab9c6c95 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eksctl

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/admin/eksctl/default.nix:20:3:
```
   |
20 |   buildFlags = [ "-tags netgo" "-tags release" ];
   |   ^
```
