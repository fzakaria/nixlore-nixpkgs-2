From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally: init at unstable-2023-08-25
Date: Thu, 07 Sep 2023 09:04:13 +0000
Message-ID: <251051.rc1318313213@nixpkgs.nixlore.dev>
In-Reply-To: <251051.rc1318293699@nixpkgs.nixlore.dev>
References: <251051@nixpkgs.nixlore.dev> <251051.rc1318293699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251051#discussion_r1318313213
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/translateLocally/default.nix b/pkgs/applications/misc/translateLocally/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, cmake, qt6, libarchive, pcre2, protobuf, gperftools, blas
> +}:
> +
> +let
> +  rev = "f8a2dba0a63989c6b3a7be36f736ed478cad1dd2";
> +
> +in stdenv.mkDerivation (finalAttrs: {
> +  pname = "translateLocally";

Renamed and amended+squashed.
