From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.7.0 -> 1.7.1, init rofi-wayland at 1.7.1-wayland1
Date: Tue, 30 Nov 2021 17:12:28 +0000
Message-ID: <147758.rc759493261@nixpkgs.nixlore.dev>
In-Reply-To: <147758.patch.896bfb337db7@nixpkgs.nixlore.dev>
References: <147758@nixpkgs.nixlore.dev> <147758.patch.896bfb337db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147758#discussion_r759493261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -55,13 +63,16 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    doCheck = false;
>  
>    meta = with lib; {
>      description = "Window switcher, run dialog and dmenu replacement";
> -    homepage = "https://github.com/davatorium/rofi";
> +    homepage = "https://github.com/${owner}/rofi";

Not a fan of such hacks because no I no longer can click on the link. Maybe we split it into two files or use overrideAttr.
