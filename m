From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wxGTK30-gtk2,wxGTK30-gtk3: add missing buildInput on Darwin
Date: Thu, 16 Jun 2022 17:37:12 +0000
Message-ID: <177827.rc899361809@nixpkgs.nixlore.dev>
In-Reply-To: <177827.rc899062513@nixpkgs.nixlore.dev>
References: <177827@nixpkgs.nixlore.dev> <177827.rc899062513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177827#discussion_r899361809
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
> @@ -28,18 +30,17 @@ stdenv.mkDerivation rec {
> [...]
>        wxSVG is C++ library to create, manipulate and render Scalable Vector
>        Graphics (SVG) files with the wxWidgets toolkit.
>      '';
> -    license = with licenses; gpl2Plus;
> -    maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = wxGTK.meta.platforms;
> -    broken = stdenv.isDarwin;
> +    homepage = "http://wxsvg.sourceforge.net/";

When touching a package I'll usually reorder the meta attributes based on my understanding of what's best practice (if I notice).
