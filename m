From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma5: 5.22.5 -> 5.23.0
Date: Fri, 15 Oct 2021 12:41:21 +0000
Message-ID: <141670.rc729781930@nixpkgs.nixlore.dev>
In-Reply-To: <141670.patch.9e36a223d26b@nixpkgs.nixlore.dev>
References: <141670@nixpkgs.nixlore.dev> <141670.patch.9e36a223d26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141670#discussion_r729781930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/breeze-gtk.nix b/pkgs/desktops/plasma-5/breeze-gtk.nix
> @@ -10,5 +10,8 @@ mkDerivation {
>      sed -i cmake/FindGTKEngine.cmake \
>        -e "s|\''${KDE_INSTALL_FULL_LIBDIR}|${getLib gtk2}/lib|"
>    '';
> +  preBuild = ''

```suggestion
```
