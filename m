From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratos: 0.6.0-alpha.2 -> 0.7.1-alpha.1
Date: Mon, 02 Aug 2021 09:57:35 +0000
Message-ID: <132399.c890892757@nixpkgs.nixlore.dev>
In-Reply-To: <132399@nixpkgs.nixlore.dev>
References: <132399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132399#issuecomment-890892757
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132399` at 66658df9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kratos

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/applications/misc/kratos/default.nix:18:3:
```
   |
18 |   buildFlags = [ "-tags sqlite" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 132399` at 66658df9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kratos

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/applications/misc/kratos/default.nix:18:3:
```
   |
18 |   buildFlags = [ "-tags sqlite" ];
   |   ^
```
