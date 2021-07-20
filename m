From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: 0.56.0 -> 0.57.0
Date: Tue, 20 Jul 2021 12:59:16 +0000
Message-ID: <130773.c883372124@nixpkgs.nixlore.dev>
In-Reply-To: <130773@nixpkgs.nixlore.dev>
References: <130773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130773#issuecomment-883372124
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130773` at 148366e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 130773` at 148366e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
