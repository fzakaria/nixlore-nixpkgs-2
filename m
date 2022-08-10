From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Wed, 10 Aug 2022 22:40:24 +0000
Message-ID: <185714.rc942963112@nixpkgs.nixlore.dev>
In-Reply-To: <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r942963112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -195,30 +223,26 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DENABLE_JOURNALD_LOG=OFF"
>      "-DENABLE_QUARTZ_TARGET=ON"
> -    "-DENABLE_VIDEO=ON"
> -    "-DENABLE_WEBGL=OFF"
> -    "-DENABLE_WEB_AUDIO=OFF"
>      "-DENABLE_X11_TARGET=OFF"
> -    "-DUSE_APPLE_ICU=OFF"
> +    "-DUSE_APPLE_ICU=OFF" # recommended, see 220081

Can you use full URLs? It is less annoying that way.
