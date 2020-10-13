From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 13 Oct 2020 21:01:08 +0000
Message-ID: <96910.rc504255927@nixpkgs.nixlore.dev>
In-Reply-To: <96910.rc504111170@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev> <96910.rc504111170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#discussion_r504255927
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/wordpress-core.nix b/pkgs/servers/web-apps/wordpress/wordpress-core.nix
> @@ -0,0 +1,12 @@
> +{ stdenv, wordpress }:
> +
> +with stdenv.lib;

If you meant the stdenv thingy - I removed it.
