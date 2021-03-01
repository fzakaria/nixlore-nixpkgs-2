From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: 0.38.0 -> 0.39.0
Date: Mon, 01 Mar 2021 00:29:03 +0000
Message-ID: <114708.c787558321@nixpkgs.nixlore.dev>
In-Reply-To: <114708@nixpkgs.nixlore.dev>
References: <114708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114708#issuecomment-787558321
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114708` at f6113b31 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- eksctl <https://gist.github.com/269a8e78df3a9fbedaa94c4c90495367>

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/admin/eksctl/default.nix:20:3:
```
   |
20 |   buildFlags = [ "-tags netgo" "-tags release" ];
   |   ^
```
