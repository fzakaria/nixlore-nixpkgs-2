From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 2.5.4 -> 3.0.0
Date: Fri, 25 Aug 2023 07:49:40 +0000
Message-ID: <250171.rc1305315463@nixpkgs.nixlore.dev>
In-Reply-To: <250171.rc1305113687@nixpkgs.nixlore.dev>
References: <250171@nixpkgs.nixlore.dev> <250171.rc1305113687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250171#discussion_r1305315463
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1473,6 +1473,7 @@ mapAliases ({
>    quake3game = throw "'quake3game' has been renamed to/replaced by 'ioquake3'"; # Converted to throw 2022-02-22
>    quaternion-git = throw "quaternion-git has been removed in favor of the stable version 'quaternion'"; # Added 2020-04-09
>    quilter = throw "quilter has been removed from nixpkgs, as it was unmaintained"; # Added 2021-08-03
> +  qutebrowser-qt6 = throw "'qutebrowser-qt6' has been replaced by 'qutebrowser', since the the qt5 version has been removed"; # Added 2023-08-19

I followed other Qt applications that did a similar migration.
