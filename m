From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pixcat: init at 0.1.4
Date: Wed, 20 Apr 2022 13:53:26 +0000
Message-ID: <162556.rc854164290@nixpkgs.nixlore.dev>
In-Reply-To: <162556.rc851567334@nixpkgs.nixlore.dev>
References: <162556@nixpkgs.nixlore.dev> <162556.rc851567334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162556#discussion_r854164290
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6096,6 +6096,8 @@ in {
>  
>    pdunehd = callPackage ../development/python-modules/pdunehd { };
>  
> +  pixcat = callPackage ../development/python-modules/pixcat { };

The package is meant as a python dependency as well, is that enough?
