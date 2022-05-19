From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/gear: 22.04.0 -> 22.04.1
Date: Thu, 19 May 2022 18:04:15 +0000
Message-ID: <172733.rc877375637@nixpkgs.nixlore.dev>
In-Reply-To: <172733.rc877328566@nixpkgs.nixlore.dev>
References: <172733@nixpkgs.nixlore.dev> <172733.rc877328566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172733#discussion_r877375637
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/calligra/default.nix b/pkgs/applications/office/calligra/default.nix
> @@ -30,18 +30,23 @@ mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      name = "calligra-poppler-22.03.patch";
> +      url = "https://invent.kde.org/office/calligra/-/commit/236bacbe.patch";
> +      sha256 = "sha256-9DmKPCvEFy2Cs3g7350iOCF5Vrx1HL+/8jr+Tb44CyE=";
> +    })
> +    (fetchpatch {
> +      name = "calligra-poppler-22.04.patch";
> +      url = "https://invent.kde.org/office/calligra/-/commit/6b75bec7.patch";

Done; amended to avoid commit history spam
