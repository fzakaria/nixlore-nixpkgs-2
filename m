From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Mon, 15 Nov 2021 10:40:57 +0000
Message-ID: <141448.rc749200161@nixpkgs.nixlore.dev>
In-Reply-To: <141448.patch.3e84ebc84586@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev> <141448.patch.3e84ebc84586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#discussion_r749200161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -1,5 +1,5 @@
>  { lib
> -, localSystem, crossSystem, config, overlays, crossOverlays ? []
> +, localSystem, crossSystem, config, overlays, crossOverlays ? [], ...

Why do we suddenly need to accept any input here and in the other files below? I don't think that is a good idea because it swallows mistakes like typos and makes.
