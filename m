From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perl: 5.34.1 -> 5.36.0, perldevel: 5.35.9 -> 5.37.0, perl-cross: 31dac3e2 -> c8760457
Date: Mon, 06 Jun 2022 14:09:57 +0000
Message-ID: <176320.c1147490274@nixpkgs.nixlore.dev>
In-Reply-To: <176320@nixpkgs.nixlore.dev>
References: <176320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176320#issuecomment-1147490274
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perl536
@GrahamcOfBorg build pkgsCross.armv7l-hf-multiplatform.perl536
@GrahamcOfBorg build pkgsMusl.perl536
@GrahamcOfBorg build pkgsi686Linux.perl536

@GrahamcOfBorg build perl536
@GrahamcOfBorg build perl534
@GrahamcOfBorg build perldevel

@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perlPackages.HTTPDaemon
@GrahamcOfBorg build perlPackages.DBDmysql perlPackages.IOSocketSSL
@GrahamcOfBorg build hydra-unstable

@GrahamcOfBorg test switchTest
