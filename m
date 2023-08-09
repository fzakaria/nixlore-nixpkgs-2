From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "invidious: unstable-2023-06-06 -> unstable-2023-07-05"
Date: Wed, 09 Aug 2023 20:54:37 +0000
Message-ID: <248186.c1672135323@nixpkgs.nixlore.dev>
In-Reply-To: <248186@nixpkgs.nixlore.dev>
References: <248186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248186#issuecomment-1672135323
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248186` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- invidious

Hash sanity:
```console
(pkgs/servers/invidious)
$ git log
commit 0757162b3af0243ca38ff3327235a1d2965073a7 (HEAD)
Date:   Wed Jun 7 17:59:17 2023 +0200

    invidious: unstable-2023-05-25 -> unstable-2023-06-06

$ nix-prefetch -I 'nixpkgs=../../..' "invidious"
The package invidious-unstable-2023-06-06 will be fetched as follows:
> fetchFromGitHub {
>   fetchSubmodules = true;
>   owner = "iv-org";
>   repo = "invidious";
>   rev = "545a5937d87d31622e87bb2ba8151f8aecd66c81";
>   sha256 = "sha256-1Ra3nLO2DsnTvyovteF0cOIl07GHbJyPbTYBRIyKuAs=";
> }

sha256-1Ra3nLO2DsnTvyovteF0cOIl07GHbJyPbTYBRIyKuAs=
```
