From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 12 Sep 2021 14:57:50 +0000
Message-ID: <136039.rc706850118@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc706845771@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc706845771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r706850118
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnetCorePackages, openssl, nixosTests }:
> +
> +let
> +  os = if stdenv.isDarwin then "osx" else "linux";

Ah agreed, sounds good!
