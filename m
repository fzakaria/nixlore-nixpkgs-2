From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tintin: restore, 2.02.12 -> 2.02.20, adopt
Date: Tue, 02 Aug 2022 23:26:33 +0000
Message-ID: <180741.rc936111941@nixpkgs.nixlore.dev>
In-Reply-To: <180741.patch.3d55811e1cdd@nixpkgs.nixlore.dev>
References: <180741@nixpkgs.nixlore.dev> <180741.patch.3d55811e1cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180741#discussion_r936111941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tintin/default.nix b/pkgs/games/tintin/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, lib, zlib, pcre
> +, memorymappingHook, memstreamHook
> +, tlsSupport ? true, gnutls
> +# ^ set { tlsSupport = false; } to reduce closure size by ~= 18.6 MB

First of all I would drop that number because it is probably outdated and secondly I am not sure if that is worth it at all. There is probably a gnutls on every system already.
