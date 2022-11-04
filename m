From: "O8888" <O8888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-linux: init at 0.10.0
Date: Fri, 04 Nov 2022 18:33:34 +0000
Message-ID: <199546.rc1014343213@nixpkgs.nixlore.dev>
In-Reply-To: <199546.rc1014341633@nixpkgs.nixlore.dev>
References: <199546@nixpkgs.nixlore.dev> <199546.rc1014341633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199546#discussion_r1014343213
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
> @@ -0,0 +1,71 @@
> +{
> +  pkgs,
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  enable-csd ? true,

the tabbar buttons: max min and close
