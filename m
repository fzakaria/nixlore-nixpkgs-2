From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: 3.14.4 -> 3.14.5
Date: Wed, 03 Mar 2021 03:39:31 +0000
Message-ID: <114930.c789403830@nixpkgs.nixlore.dev>
In-Reply-To: <114930@nixpkgs.nixlore.dev>
References: <114930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114930#issuecomment-789403830
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114930` at 80dfe7e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libdigidocpp <https://gist.github.com/65eaebc28bb13173493c7b535dee93b1>
- qdigidoc <https://gist.github.com/9bc3e30f39d91a75e45607a9080d34be>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libdigidocpp/default.nix:23:5:
```
   |
23 |     license = licenses.lgpl2;
   |     ^
```
