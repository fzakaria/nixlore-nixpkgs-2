From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Sat, 30 Jul 2022 17:36:08 +0000
Message-ID: <181948.rc933861262@nixpkgs.nixlore.dev>
In-Reply-To: <181948.rc933809188@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.rc933809188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r933861262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, symlinkJoin
> +, withDebug ? false
> +, commonCxxFlags ? ""
> +, debugCxxFlags ? ""

but is that something that a regular user needs all the time or something rarely used?
