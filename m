From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma_5_21: add missing dependencies
Date: Sun, 21 Mar 2021 02:00:10 +0000
Message-ID: <117086.rc598207255@nixpkgs.nixlore.dev>
In-Reply-To: <117086.patch.a1515fd46d06@nixpkgs.nixlore.dev>
References: <117086@nixpkgs.nixlore.dev> <117086.patch.a1515fd46d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117086#discussion_r598207255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
> @@ -13,9 +37,29 @@ mkDerivation {
> [...]
> +    fwupd
> +    ostree
> +    packagekit-qt
> +    pcre
> +    util-linux
>      qtquickcontrols2
> -    karchive kconfig kcrash kdbusaddons kdeclarative kio kirigami2 kitemmodels knewstuff kwindowsystem kxmlgui
> +    qtx11extras

qtx11extras, kcmutils and kidletime added.
