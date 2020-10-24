From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Sat, 24 Oct 2020 16:31:38 +0000
Message-ID: <101569.rc511489777@nixpkgs.nixlore.dev>
In-Reply-To: <101569.rc511487622@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.rc511487622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511489777
X-GitHub-Login: worldofpeace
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

There's actually hide whitespace changes on github and with git also.
