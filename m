From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PkgConfig: fix cross compilation
Date: Mon, 06 Sep 2021 10:45:03 +0000
Message-ID: <136700.c913547469@nixpkgs.nixlore.dev>
In-Reply-To: <136700@nixpkgs.nixlore.dev>
References: <136700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136700#issuecomment-913547469
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test hydra
@GrahamcOfBorg build perlPackages.PkgConfig
@GrahamcOfBorg build rt
@GrahamcOfBorg build pkgsCross.armv7l-hf-multiplatform.perlPackages.PkgConfig
