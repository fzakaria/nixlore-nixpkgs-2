From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: init at 0.13.19
Date: Tue, 07 Jun 2022 15:48:48 +0000
Message-ID: <167959.c1148851337@nixpkgs.nixlore.dev>
In-Reply-To: <167959@nixpkgs.nixlore.dev>
References: <167959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167959#issuecomment-1148851337
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested and indeed the build fails.
There is no way to build libz dynamically, so I'm not sure how to fix this.
I've tried a couple of things, but all failed.
things like `LIBZ_SYS_STATIC=0` , adding cmake to the list of native dependencies will fail for other reasons.
There is an issue in libz-sys to allow to build dynamically, but it looks like the maintainer is uninterested.
