From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossfire-server: Use python39 instead of python3
Date: Wed, 17 May 2023 09:18:41 +0000
Message-ID: <232282.rc1196200019@nixpkgs.nixlore.dev>
In-Reply-To: <232282.patch.a0a80ae06ed3@nixpkgs.nixlore.dev>
References: <232282@nixpkgs.nixlore.dev> <232282.patch.a0a80ae06ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232282#discussion_r1196200019
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-server.nix b/pkgs/games/crossfire/crossfire-server.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchsvn, autoreconfHook,
> -  autoconf, automake, libtool, flex, perl, check, pkg-config, python3,
> +  autoconf, automake, libtool, flex, perl, check, pkg-config, python39,

Add a comment on why this is needed
