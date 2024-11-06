From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.jdk11.override { enableGnome2 = false; }`
Date: Wed, 06 Nov 2024 05:02:30 +0000
Message-ID: <217703.c2458730654@nixpkgs.nixlore.dev>
In-Reply-To: <217703@nixpkgs.nixlore.dev>
References: <217703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217703#issuecomment-2458730654
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/353952 will fix openjdk cross, we don't have java jdk anymore

> the binary is probably gonna be named autoconf-aarch64-unknown-linux-gnu in cross-compile scenarios…

It's not, the build tries to use `which` which fails
