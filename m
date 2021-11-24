From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] cinnamon: package and add default xapps, upgrade to latest
Date: Wed, 24 Nov 2021 15:37:28 +0000
Message-ID: <147080.rc756195705@nixpkgs.nixlore.dev>
In-Reply-To: <147080.patch.575e61ac7f1f@nixpkgs.nixlore.dev>
References: <147080@nixpkgs.nixlore.dev> <147080.patch.575e61ac7f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147080#discussion_r756195705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
>      xorg.libXcomposite
>  
>      systemd
> +    elogind

systemd should already provide the same features as elogind.
