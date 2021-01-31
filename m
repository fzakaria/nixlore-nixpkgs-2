From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Miscellaneous XFCE plugin updates
Date: Sun, 31 Jan 2021 13:49:15 +0000
Message-ID: <111394.rc567429304@nixpkgs.nixlore.dev>
In-Reply-To: <111394.patch.b831e09bf4df@nixpkgs.nixlore.dev>
References: <111394@nixpkgs.nixlore.dev> <111394.patch.b831e09bf4df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111394#discussion_r567429304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix
> @@ -42,6 +56,6 @@ stdenv.mkDerivation rec {
>      description = "CPU graph show for Xfce panel";
>      license = licenses.gpl2Plus;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.AndersonTorres ];
> +    maintainers = [ ];

It is not ideal to leave packages without any maintainer.
