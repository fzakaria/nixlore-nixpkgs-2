From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper produces binaries for build instead of host
Date: Sat, 28 May 2022 06:46:27 +0000
Message-ID: <175045.c1140188285@nixpkgs.nixlore.dev>
In-Reply-To: <175045@nixpkgs.nixlore.dev>
References: <175045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175045#issuecomment-1140188285
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and `cc` defaults to `stdenv.cc` which is `buildPackages.cc` per https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368565351

~~missing compiler arguments? (target)~~

https://github.com/NixOS/nixpkgs/blob/dbd004ea9bee830402aa410c6b8a0a493efa454b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh#L46-L52

~~maybe use cmake?~~

shrug : /
