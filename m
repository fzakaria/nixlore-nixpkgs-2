From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perl: 5.34.0 -> 5.34.1, perldevel: 5.35.4 -> 5.35.9, perl.perl-cross: 393821c7 -> 1.3.7
Date: Wed, 16 Mar 2022 14:45:42 +0000
Message-ID: <164301.c1069208251@nixpkgs.nixlore.dev>
In-Reply-To: <164301@nixpkgs.nixlore.dev>
References: <164301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164301#issuecomment-1069208251
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perl534
@GrahamcOfBorg build pkgsCross.armv7l-hf-multiplatform.perl534
@GrahamcOfBorg build pkgsMusl.perl534
@GrahamcOfBorg build pkgsi686Linux.perl534
@GrahamcOfBorg build perl534

@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perlPackages.HTTPDaemon
@GrahamcOfBorg build perlPackages.DBDmysql perlPackages.IOSocketSSL
@GrahamcOfBorg build hydra-unstable
