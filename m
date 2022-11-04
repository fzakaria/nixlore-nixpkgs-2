From: "sioodmy" <sioodmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloneit: init at 0.1.0
Date: Fri, 04 Nov 2022 14:25:02 +0000
Message-ID: <199374.rc1014085171@nixpkgs.nixlore.dev>
In-Reply-To: <199374.rc1013434712@nixpkgs.nixlore.dev>
References: <199374@nixpkgs.nixlore.dev> <199374.rc1013434712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199374#discussion_r1014085171
X-GitHub-Login: sioodmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cloneit/default.nix b/pkgs/tools/misc/cloneit/default.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  stdenv,
> +  openssl,
> +}:

its formatted using [alejandra](https://github.com/kamadorueda/alejandra)
