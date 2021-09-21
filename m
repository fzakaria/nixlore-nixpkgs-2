From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: meta.platforms = lib.platforms.all and 1.13.0 -> 1.13.1
Date: Tue, 21 Sep 2021 09:38:09 +0000
Message-ID: <138780.c923808694@nixpkgs.nixlore.dev>
In-Reply-To: <138780@nixpkgs.nixlore.dev>
References: <138780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138780#issuecomment-923808694
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzizou Thank you a lot for reviewing this change.

I'm not familiar with it either, but I notice that Debian and RPM provides the aarch64 version of this package, and this library is also provided by Homebrew.

There is a dependency called `libpsm2` that only builds under `x86_64`. Debian seems to opt-in this dependency on the `x86-64` platform, and it doesn't appear inside the Homebrew formulae of libfabric.

It would need more people to test it.

https://packages.debian.org/source/bullseye/libfabric
https://formulae.brew.sh/formula/libfabric#default
