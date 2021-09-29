From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-containerregistry: 0.4.1 -> 0.6.0
Date: Wed, 29 Sep 2021 20:05:14 +0000
Message-ID: <139947.rc718845018@nixpkgs.nixlore.dev>
In-Reply-To: <139947.rc718842254@nixpkgs.nixlore.dev>
References: <139947@nixpkgs.nixlore.dev> <139947.rc718842254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139947#discussion_r718845018
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13873,6 +13873,10 @@ with pkgs;
>      llvmPackages = llvmPackages_latest;
>    };
>  
> +  crane = go-containerregistry.overrideAttrs (oldAttrs: rec {
> +    subPackages = [ "cmd/crane" ];
> +  });

Fixed. Much better now!
