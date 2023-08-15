From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 15:09:05 +0000
Message-ID: <249297.rc1294726132@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294350028@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294350028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294726132
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/requirements-txt.patch b/pkgs/development/python-modules/paddleocr/requirements-txt.patch
> @@ -0,0 +1,26 @@
> [...]
> + premailer
> +@@ -16,4 +12,4 @@ openpyxl
> + attrdict
> + Polygon3
> + lanms-neo==1.0.2
> +-PyMuPDF<1.21.0
> +\ No newline at end of file
> ++PyMuPDF

> It looks like the pythonRelaxDepsHook only works for wheel packages?

The wheel referred to here is the build output, and it does not matter whether the format is a wheel or not.
