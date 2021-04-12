From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.pycairo: init at 1.18.2
Date: Mon, 12 Apr 2021 00:45:31 +0000
Message-ID: <119185.rc611271763@nixpkgs.nixlore.dev>
In-Reply-To: <119185.patch.7f0e7c858611@nixpkgs.nixlore.dev>
References: <119185@nixpkgs.nixlore.dev> <119185.patch.7f0e7c858611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119185#discussion_r611271763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -391,6 +391,10 @@ with self; with super; {
>  
>    pyblosxom = callPackage ../development/python-modules/pyblosxom { };
>  
> +  pycairo = callPackage ../development/python-modules/pycairo/1.18.nix {

~~Isn't the default.nix now unused or do I miss something?~~

python2-packages.nix... Didn't look at the name.
