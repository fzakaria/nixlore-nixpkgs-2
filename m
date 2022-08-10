From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Wed, 10 Aug 2022 00:24:25 +0000
Message-ID: <185714.rc941906528@nixpkgs.nixlore.dev>
In-Reply-To: <185714.rc941215570@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.rc941215570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941906528
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -93,6 +108,17 @@ stdenv.mkDerivation rec {
>        src = ./fdo-backend-path.patch;
>        wpebackend_fdo = libwpe-fdo;
>      })
> +  ] ++ [
> +    # https://bugs.webkit.org/show_bug.cgi?id=232934

Done.
