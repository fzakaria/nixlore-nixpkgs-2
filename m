From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagemagick: 7.1.1-19 -> 7.1.1-20
Date: Tue, 24 Oct 2023 16:39:19 +0000
Message-ID: <260245.c1777618507@nixpkgs.nixlore.dev>
In-Reply-To: <260245@nixpkgs.nixlore.dev>
References: <260245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260245#issuecomment-1777618507
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> convert -background none -resize 16x16 ../logo/nix-snowflake.svg 16x16/apps/nix-snowflake.png
> convert: time limit exceeded `../logo/nix-snowflake.svg' @ fatal/cache.c/GetImagePixelCache/1707.
> ```

This type of error is maybe the reason for the `perlPackages.ImageMagick` tests failing.
