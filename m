From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: 1.2 -> 1.3.5
Date: Sat, 20 Feb 2021 19:09:18 +0000
Message-ID: <113813.rc579695670@nixpkgs.nixlore.dev>
In-Reply-To: <113813.patch.0226cf06f1a1@nixpkgs.nixlore.dev>
References: <113813@nixpkgs.nixlore.dev> <113813.patch.0226cf06f1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113813#discussion_r579695670
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -23,16 +23,20 @@ mkDerivation rec {
> [...]
>  
>    cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
>      "-DTDESKTOP_API_TEST=ON"
> +    "-DDESKTOP_APP_USE_PACKAGED_GSL=OFF"
>      "-DDESKTOP_APP_USE_PACKAGED_RLOTTIE=OFF"
>      "-DDESKTOP_APP_USE_PACKAGED_VARIANT=OFF"
> +    "-DTDESKTOP_USE_PACKAGED_TGVOIP=OFF"

Took it from here: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=kotatogram-desktop#n60
