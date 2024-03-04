From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirbuster: init at 1.0-RC1
Date: Mon, 04 Mar 2024 07:53:53 +0000
Message-ID: <184779.rc1510714286@nixpkgs.nixlore.dev>
In-Reply-To: <184779.rc1510707610@nixpkgs.nixlore.dev>
References: <184779@nixpkgs.nixlore.dev> <184779.rc1510707610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184779#discussion_r1510714286
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirbuster/package.nix b/pkgs/by-name/di/dirbuster/package.nix
> @@ -0,0 +1,74 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, makeWrapper

Oh. OK let's leave it like that then. Weird, but ok.
