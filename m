From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: cleanup love related packages
Date: Sat, 15 Jan 2022 16:17:36 +0000
Message-ID: <155106.rc785329144@nixpkgs.nixlore.dev>
In-Reply-To: <155106.patch.cf1d0dd79d74@nixpkgs.nixlore.dev>
References: <155106@nixpkgs.nixlore.dev> <155106.patch.cf1d0dd79d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155106#discussion_r785329144
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -840,6 +840,7 @@ mapAliases ({
>    qt-recordmydesktop = throw "qt-recordmydesktop has been removed from nixpkgs, as it's abandoned and uses deprecated libraries"; # added 2019-12-10
>    qt-3 = throw "qt-3 has been removed from nixpkgs, as it's unmaintained and insecure"; # added 2021-02-15
>    rfkill = throw "rfkill has been removed, as it's included in util-linux"; # added 2020-08-23
> +  rimshot = throw "rimshot has been removed, as it's no broken and no longer maintained upstream"; # added 2022-01-15

"no broken", you probably meant "now broken".
