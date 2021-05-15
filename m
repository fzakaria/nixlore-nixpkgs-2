From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove libco-canonical
Date: Sat, 15 May 2021 18:34:50 +0000
Message-ID: <123139.c841705922@nixpkgs.nixlore.dev>
In-Reply-To: <123139@nixpkgs.nixlore.dev>
References: <123139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123139#issuecomment-841705922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123139` at 3cfba505 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- dqlite
- lxd
- raft-canonical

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

Result of `nixpkgs-review pr 123139` at 3cfba505 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dqlite
- lxd
