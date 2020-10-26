From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Mon, 26 Oct 2020 02:27:41 +0000
Message-ID: <101569.rc511690799@nixpkgs.nixlore.dev>
In-Reply-To: <101569.rc511678822@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.rc511678822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511690799
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sakura/default.nix b/pkgs/applications/misc/sakura/default.nix
> @@ -32,5 +44,8 @@ stdenv.mkDerivation rec {
>        terminals in one window and adds a contextual menu with some basic
>        options. No more no less.
>      '';
> -  };
> +    license     = licenses.gpl2;

It is GPL2Only
