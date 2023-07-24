From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjack2: fix cross compilation
Date: Mon, 24 Jul 2023 20:39:21 +0000
Message-ID: <245228.rc1272732171@nixpkgs.nixlore.dev>
In-Reply-To: <245228.rc1272651698@nixpkgs.nixlore.dev>
References: <245228@nixpkgs.nixlore.dev> <245228.rc1272651698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245228#discussion_r1272732171
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
> @@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    prePatch = ''
>      substituteInPlace svnversion_regenerate.sh \
> -        --replace /bin/bash ${bash}/bin/bash
> +        --replace /bin/bash ${buildPackages.bash}/bin/bash

Done
