From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: disable gtkdocs when cross compiling
Date: Sun, 16 Jan 2022 22:58:30 +0000
Message-ID: <152704.rc785533129@nixpkgs.nixlore.dev>
In-Reply-To: <152704.rc785508328@nixpkgs.nixlore.dev>
References: <152704@nixpkgs.nixlore.dev> <152704.rc785508328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152704#discussion_r785533129
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -25,6 +25,7 @@
>  , elogind
>  # needed until gobject-introspection does cross-compile (https://github.com/NixOS/nixpkgs/pull/88222)
>  , withIntrospection ? (stdenv.buildPlatform == stdenv.hostPlatform)
> +, withGtkDoc ? (stdenv.buildPlatform == stdenv.hostPlatform)

@pennae done
