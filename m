From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Sat, 24 Oct 2020 20:18:07 +0000
Message-ID: <101569.rc511510370@nixpkgs.nixlore.dev>
In-Reply-To: <101569.rc511487622@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.rc511487622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511510370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sakura/default.nix b/pkgs/applications/misc/sakura/default.nix
> @@ -1,27 +1,37 @@
> [...]
> +, cmake
> +, pkgconfig
> +, gtk3
> +, perl
> +, vte
> +, pcre2
> +, glib 
> +, makeWrapper }:

Doesn't seem to work here.
