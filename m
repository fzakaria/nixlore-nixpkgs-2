From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Sat, 29 Aug 2020 21:08:41 +0000
Message-ID: <96624.rc479690312@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.ab86760cc8ac@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.ab86760cc8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r479690312
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4609,8 +4623,11 @@ in {
>  
>    leveldb = callPackage ../development/python-modules/leveldb { };
>  
> +  python-keystoneclient = disabledIf (!pythonOlder "3.8") (callPackage ../development/python-modules/python-keystoneclient { });
> +
>    python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
>  
> +

Stray newline?
