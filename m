From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 13 Oct 2020 16:51:30 +0000
Message-ID: <96910.rc504111170@nixpkgs.nixlore.dev>
In-Reply-To: <96910.patch.5ef625bf391e@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev> <96910.patch.5ef625bf391e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#discussion_r504111170
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/wordpress-core.nix b/pkgs/servers/web-apps/wordpress/wordpress-core.nix
> @@ -0,0 +1,12 @@
> +{ stdenv, wordpress }:
> +
> +with stdenv.lib;

What is this needed for?
