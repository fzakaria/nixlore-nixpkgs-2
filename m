From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: 3.14.6 -> 3.14.7
Date: Sun, 15 Aug 2021 02:59:42 +0000
Message-ID: <133994.c898987683@nixpkgs.nixlore.dev>
In-Reply-To: <133994@nixpkgs.nixlore.dev>
References: <133994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133994#issuecomment-898987683
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133994` at 218b9d09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- libdigidocpp
- qdigidoc

--------

Result of `nixpkgs-review pr 133994` at 218b9d09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- libdigidocpp
- qdigidoc

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libdigidocpp/default.nix:23:5:
```
   |
23 |     license = licenses.lgpl2;
   |     ^
```
