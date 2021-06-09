From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libquotient: 0.6.6 -> 0.6.7
Date: Wed, 09 Jun 2021 03:03:40 +0000
Message-ID: <126276.c857335070@nixpkgs.nixlore.dev>
In-Reply-To: <126276@nixpkgs.nixlore.dev>
References: <126276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126276#issuecomment-857335070
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126276` at 3fef1370 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- neochat
- quaternion

--------

Result of `nixpkgs-review pr 126276` at 3fef1370 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
