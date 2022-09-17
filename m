From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sat, 17 Sep 2022 15:44:31 +0000
Message-ID: <182580.rc973599457@nixpkgs.nixlore.dev>
In-Reply-To: <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r973599457
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25333,7 +25331,9 @@ with pkgs;
>  
>    adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
>  
> -  adw-gtk3 = callPackage ../data/themes/adw-gtk3 { };

Why is this package being removed?
