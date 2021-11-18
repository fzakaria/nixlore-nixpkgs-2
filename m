From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ropgadget: 6.5 -> 6.6
Date: Thu, 18 Nov 2021 23:23:38 +0000
Message-ID: <129411.rc752700676@nixpkgs.nixlore.dev>
In-Reply-To: <129411.rc664658263@nixpkgs.nixlore.dev>
References: <129411@nixpkgs.nixlore.dev> <129411.rc664658263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129411#discussion_r752700676
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7630,7 +7630,7 @@ in {
>  
>    rope = callPackage ../development/python-modules/rope { };
>  
> -  ROPGadget = callPackage ../development/python-modules/ROPGadget { };
> +  ropgadget = callPackage ../development/python-modules/ropgadget { };

Would definitely make sense to expose the script part.
