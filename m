From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmppc: init at 0.1.2
Date: Mon, 16 May 2022 15:55:14 +0000
Message-ID: <171587.rc873895290@nixpkgs.nixlore.dev>
In-Reply-To: <171587.patch.9e22fffe94ec@nixpkgs.nixlore.dev>
References: <171587@nixpkgs.nixlore.dev> <171587.patch.9e22fffe94ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171587#discussion_r873895290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/xmppc/default.nix b/pkgs/applications/networking/instant-messengers/xmppc/default.nix
> @@ -0,0 +1,38 @@
> +{lib, stdenv, fetchFromGitea, autoconf-archive, autoreconfHook, pkg-config, libstrophe, glib, gpgme }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xmppc";
> +  version = "0.1.2";
> +

Normally we would put src here instead.
