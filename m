From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttercup-desktop: init at 2.13.0
Date: Wed, 27 Oct 2021 19:44:40 +0000
Message-ID: <142814.rc737791609@nixpkgs.nixlore.dev>
In-Reply-To: <142814.rc737759986@nixpkgs.nixlore.dev>
References: <142814@nixpkgs.nixlore.dev> <142814.rc737759986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142814#discussion_r737791609
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/buttercup-desktop/default.nix b/pkgs/tools/security/buttercup-desktop/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "buttercup-desktop";
> +  version = "2.12.0";
> +  name = "buttercup-desktop-${version}";

Solved
