From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumina.lumina: add code specific to NixOS
Date: Sun, 16 Jan 2022 17:30:36 +0000
Message-ID: <154757.rc785472560@nixpkgs.nixlore.dev>
In-Reply-To: <154757.patch.ca788f07734f@nixpkgs.nixlore.dev>
References: <154757@nixpkgs.nixlore.dev> <154757.patch.ca788f07734f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154757#discussion_r785472560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
> @@ -53,16 +70,26 @@ mkDerivation rec {
>    dontDropIconThemeCache = true;
>  
>    patches = [
> -    ./LuminaOS-NixOS.cpp.patch
> +    (fetchpatch {
> +      name = "Add-LuminaOS-NixOS.cpp.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/lumina-desktop/lumina/pull/802.patch";
> +      sha256 = "sha256-YgTKEvlWd3Ys9IUxcXqvrfV258mXTW/MRhWLj8pP23o=";

```suggestion
      sha256 = "0qh9n2gg55axvwih318mmz10b2mgj2cvhm3yj0z8psxszf0cpf5n";
```
