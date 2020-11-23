From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perldevel: 5.33.3 -> 5.33.4, perl-cross: 65e06e2 -> 6c11560
Date: Mon, 23 Nov 2020 01:05:07 +0000
Message-ID: <104607.c731881698@nixpkgs.nixlore.dev>
In-Reply-To: <104607@nixpkgs.nixlore.dev>
References: <104607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104607#issuecomment-731881698
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perldevel
@GrahamcOfBorg build pkgsCross.armv7l-hf-multiplatform.perldevel
@GrahamcOfBorg build pkgsMusl.perldevel
@GrahamcOfBorg build pkgsi686Linux.perldevel
@GrahamcOfBorg build perldevel

Cross non-devel perl:
@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perl
@GrahamcOfBorg build pkgsCross.armv7l-hf-multiplatform.perl
