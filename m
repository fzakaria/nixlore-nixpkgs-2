From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: init at 22-03-21-2
Date: Wed, 22 Mar 2023 00:43:13 +0000
Message-ID: <222437.rc1144118826@nixpkgs.nixlore.dev>
In-Reply-To: <222437.rc1144111304@nixpkgs.nixlore.dev>
References: <222437@nixpkgs.nixlore.dev> <222437.rc1144111304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222437#discussion_r1144118826
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13055,6 +13055,8 @@ with pkgs;
>  
>    typos = callPackage ../development/tools/typos { };
>  
> +  typst = callPackage ../tools/typesetting/typst { };

I prefer `typst` since this is the name of the executable and the repository, if the repo gets a gui, it can go in the same package so we can save compilation time, or it can go to a separate package with the name of the gui executable
