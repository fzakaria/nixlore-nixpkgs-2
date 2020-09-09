From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Wed, 09 Sep 2020 08:08:51 +0000
Message-ID: <97479.c689402303@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-689402303
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since last time [this](https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587231983) was useful to many, here's one way to build all packages which have you as maintainer:
* ~~apply #97514~~ Pull from `master` or `release-20.09` so you have the latest build.nix mentioned below
* run `nix-build maintainers/scripts/build.nix --argstr maintainer fgaz` (adjust the maintainer name to yourself)
