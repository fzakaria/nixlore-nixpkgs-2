From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Sat, 25 Jun 2022 10:35:00 +0000
Message-ID: <178289.rc906666430@nixpkgs.nixlore.dev>
In-Reply-To: <178289.rc906107746@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev> <178289.rc906107746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#discussion_r906666430
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -129,10 +119,11 @@ stdenv.mkDerivation rec {
>      "swresample"
>      "swscale"
>      "jpeg"
> -    "png"
> +    # "png"

libpng.so has been removed from `opt/kingsoft/wps-office/office6`
