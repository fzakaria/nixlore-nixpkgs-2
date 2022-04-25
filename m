From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Mon, 25 Apr 2022 23:48:22 +0000
Message-ID: <169600.rc858108074@nixpkgs.nixlore.dev>
In-Reply-To: <169600.patch.5223d2c13b77@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.patch.5223d2c13b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r858108074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kaddressbook.nix b/pkgs/applications/kde/kaddressbook.nix
> @@ -21,4 +21,7 @@ mkDerivation {
>      kdbusaddons ki18n kontactinterface kparts kpimtextedit
>      kxmlgui libkdepim libkleo mailcommon pimcommon prison qgpgme qtbase
>    ];
> +  postInstall = ''
> +    mkdir -p "$out/include/KF5"
> +  '';

Why do we need this?
