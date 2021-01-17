From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pikopixel: init at 1.0-b9e
Date: Sun, 17 Jan 2021 23:58:11 +0000
Message-ID: <106102.rc559259459@nixpkgs.nixlore.dev>
In-Reply-To: <106102.rc537340305@nixpkgs.nixlore.dev>
References: <106102@nixpkgs.nixlore.dev> <106102.rc537340305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106102#discussion_r559259459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/default.nix b/pkgs/desktops/gnustep/default.nix
> @@ -1,21 +1,22 @@
> [...]
> +    stdenv = llvmPackages.stdenv;
>  
>      gsmakeDerivation = callPackage ./make/gsmakeDerivation.nix {};
>      gorm = callPackage ./gorm {};
>      projectcenter = callPackage ./projectcenter {};
>      system_preferences = callPackage ./systempreferences {};
> -    libobjc = callPackage ./libobjc2 {
> -      stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;

Seems like an old leftover to me.
