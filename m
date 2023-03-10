From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-control-center: init at 5.6.3
Date: Fri, 10 Mar 2023 09:03:49 +0000
Message-ID: <219121.rc1132114545@nixpkgs.nixlore.dev>
In-Reply-To: <219121.rc1130057646@nixpkgs.nixlore.dev>
References: <219121@nixpkgs.nixlore.dev> <219121.rc1130057646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219121#discussion_r1132114545
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-control-center/default.nix b/pkgs/desktops/deepin/core/dde-control-center/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "fix info for other distributions";
> +      url = "https://github.com/linuxdeepin/dde-control-center/commit/32394aa84f4b575e0a84a0813ba07b72cb1ba137.patch";
> +      sha256 = "sha256-r21oczFyhKarMuEkL8Ruzd8jqB/T+MfuUGrLNeQdZB8=";
> +    })
> +    ./fix-svg-render-for-themeitem.patch
> +    ./dont-show-endUserLicenseAgreement-for-deepinos.patch

Should I replace the text？I don't find `endUserLicenseAgreement` for NixOS,
