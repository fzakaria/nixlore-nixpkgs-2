From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 16 Jan 2023 15:24:35 +0000
Message-ID: <209870.rc1071362259@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1071362259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
> @@ -31,4 +31,5 @@ stdenv.mkDerivation {
>      description = "A library for manipulating sets and relations of integer points bounded by linear constraints";
>      platforms = lib.platforms.all;
>    };
> +  passthru.isFromBootstrapFiles = false;

passthru should be above meta
