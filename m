From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] Firefox 79
Date: Wed, 05 Aug 2020 17:43:07 +0000
Message-ID: <94746.rc465896376@nixpkgs.nixlore.dev>
In-Reply-To: <94746@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746#discussion_r465896376
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nspr/4_26.nix b/pkgs/development/libraries/nspr/4_26.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, fetchurl

Should we also call this file `…_latest` like we did with a few other packages? It is always tiresome to rename it on every bump.
