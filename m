From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratos: 0.6.0-alpha.1 -> 0.6.0-alpha.2
Date: Mon, 10 May 2021 23:05:10 +0000
Message-ID: <122499.c837469234@nixpkgs.nixlore.dev>
In-Reply-To: <122499@nixpkgs.nixlore.dev>
References: <122499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122499#issuecomment-837469234
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122499` at 40d02e73 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 122499` at 40d02e73 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
