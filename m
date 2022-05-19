From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/gear: 22.04.0 -> 22.04.1
Date: Thu, 19 May 2022 17:20:46 +0000
Message-ID: <172733.rc877328566@nixpkgs.nixlore.dev>
In-Reply-To: <172733.patch.aa96ef34f474@nixpkgs.nixlore.dev>
References: <172733@nixpkgs.nixlore.dev> <172733.patch.aa96ef34f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172733#discussion_r877328566
X-GitHub-Login: SuperSandro2000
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

```suggestion
      url = "https://invent.kde.org/office/calligra/-/commit/6b75bec784c9835c78993349845d8c2ef22ec3de.patch";
```
