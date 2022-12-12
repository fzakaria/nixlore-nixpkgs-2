From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib pkg, added support for aarm64, added snick as maintainer
Date: Mon, 12 Dec 2022 17:55:35 +0000
Message-ID: <202581.rc1046184612@nixpkgs.nixlore.dev>
In-Reply-To: <202581.patch.5c97adb328d4@nixpkgs.nixlore.dev>
References: <202581@nixpkgs.nixlore.dev> <202581.patch.5c97adb328d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202581#discussion_r1046184612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -73,7 +93,7 @@ stdenv.mkDerivation rec {
>      description = "Third party drivers for the INDI astronomical software suite";
>      changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
>      license = licenses.lgpl2Plus;
> -    maintainers = with maintainers; [ hjones2199 ];
> -    platforms = platforms.linux;
> +    maintainers = with maintainers; [ hjones2199 snick ];
> +    platforms = platforms.all;

systemd is not supported on darwin
