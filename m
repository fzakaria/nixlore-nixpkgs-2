From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Tue, 23 Feb 2021 07:40:33 +0000
Message-ID: <113122.rc580821092@nixpkgs.nixlore.dev>
In-Reply-To: <113122.rc575865499@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.rc575865499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r580821092
X-GitHub-Login: r-burns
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

No worries at all, wasn't sure you got the initial suggestion. Thanks for the fix!
