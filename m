From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libquotient: 0.6.7 -> 0.6.8
Date: Wed, 25 Aug 2021 10:19:24 +0000
Message-ID: <135645.c905371775@nixpkgs.nixlore.dev>
In-Reply-To: <135645@nixpkgs.nixlore.dev>
References: <135645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135645#issuecomment-905371775
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135645` at b0483dff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libquotient
- neochat
- quaternion

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libquotient/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 135645` at b0483dff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- neochat
- quaternion
