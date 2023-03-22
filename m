From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: init at 22-03-21-2
Date: Wed, 22 Mar 2023 00:31:17 +0000
Message-ID: <222437.rc1144113753@nixpkgs.nixlore.dev>
In-Reply-To: <222437.rc1144111304@nixpkgs.nixlore.dev>
References: <222437@nixpkgs.nixlore.dev> <222437.rc1144111304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222437#discussion_r1144113753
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

Note that you will need to add `meta.mainProgram = "typst";` if you change package name.
