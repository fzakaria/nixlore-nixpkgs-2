From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fixes
Date: Sun, 20 Nov 2022 23:55:12 +0000
Message-ID: <202050.rc1027377832@nixpkgs.nixlore.dev>
In-Reply-To: <202050.rc1027376610@nixpkgs.nixlore.dev>
References: <202050@nixpkgs.nixlore.dev> <202050.rc1027376610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202050#discussion_r1027377832
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14252,13 +14252,11 @@ with pkgs;
>  
>    haskell = callPackage ./haskell-packages.nix { };
>  
> -  # Please update doc/languages-frameworks/haskell.section.md, “Our
> -  # current default compiler is”, if you bump this:

Well, we will bring the docs back into the nixpkgs manual really soon (TM), then updating this will make sense again.
