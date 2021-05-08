From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 4.13 -> 4.14
Date: Sat, 08 May 2021 22:15:44 +0000
Message-ID: <122245.c835542157@nixpkgs.nixlore.dev>
In-Reply-To: <122245@nixpkgs.nixlore.dev>
References: <122245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122245#issuecomment-835542157
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122245` at 197657d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- lxd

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

Result of `nixpkgs-review pr 122245` at 197657d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- lxd
