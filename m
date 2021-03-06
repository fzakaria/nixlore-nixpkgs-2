From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 4.11 -> 4.12
Date: Sat, 06 Mar 2021 17:22:54 +0000
Message-ID: <115273.c791993784@nixpkgs.nixlore.dev>
In-Reply-To: <115273@nixpkgs.nixlore.dev>
References: <115273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115273#issuecomment-791993784
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115273` at e4162f90 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lxd <https://gist.github.com/75ea31d50242bdd5723d3e61237f197f>

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/admin/lxd/default.nix:43:3:
```
   |
43 |   buildFlags = [ "-tags libsqlite3" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 115273` at e4162f90 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lxd <https://gist.github.com/050bac02991c1c2c2dca8dae6743dc0a>

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/admin/lxd/default.nix:43:3:
```
   |
43 |   buildFlags = [ "-tags libsqlite3" ];
   |   ^
```
