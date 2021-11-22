From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Mon, 22 Nov 2021 13:37:06 +0000
Message-ID: <146994.rc754286062@nixpkgs.nixlore.dev>
In-Reply-To: <146994.patch.d83369676cfa@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.patch.d83369676cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r754286062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10169,6 +10169,8 @@ in {
>  
>    yamale = callPackage ../development/python-modules/yamale { };
>  
> +  yamlfix = callPackage ../development/python-modules/yamlfix { };

If this is only a cli and not really used as a python library we can move it completely to a cli tool.
