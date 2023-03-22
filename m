From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: init at 22-03-21-2
Date: Wed, 22 Mar 2023 00:25:41 +0000
Message-ID: <222437.rc1144111304@nixpkgs.nixlore.dev>
In-Reply-To: <222437.patch.4ba1d74fac5c@nixpkgs.nixlore.dev>
References: <222437@nixpkgs.nixlore.dev> <222437.patch.4ba1d74fac5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222437#discussion_r1144111304
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13055,6 +13055,8 @@ with pkgs;
>  
>    typos = callPackage ../development/tools/typos { };
>  
> +  typst = callPackage ../tools/typesetting/typst { };

Should this be named `typst-cli` instead? What do you think? I prefer it being named `typst-cli` while being in the `typst` directory, perhaps they will release a gui app in the future (or not), then it could be placed in that dir.
