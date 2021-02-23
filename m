From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Tue, 23 Feb 2021 07:39:07 +0000
Message-ID: <113122.rc580820497@nixpkgs.nixlore.dev>
In-Reply-To: <113122.rc575865499@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.rc575865499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r580820497
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
> @@ -50,9 +50,7 @@
>        inherit lib;
>        inherit (buildPackages)
>          makeWrapper;
> -      inherit (pkgs)
> -        stdenv
> -        runCommand wrapBintoolsWith wrapCCWith;
> +      inherit pkgs;

sorry it took so long. Fixed now.
