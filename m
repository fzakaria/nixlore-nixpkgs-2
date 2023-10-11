From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Wed, 11 Oct 2023 14:03:32 +0000
Message-ID: <260299.rc1355064685@nixpkgs.nixlore.dev>
In-Reply-To: <260299.patch.4fa5f7334a83@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev> <260299.patch.4fa5f7334a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#discussion_r1355064685
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24699,6 +24699,8 @@ with pkgs;
>  
>    rapidjson = callPackage ../development/libraries/rapidjson { };
>  
> +  rapidjson-git = callPackage ../development/libraries/rapidjson/git.nix { };

We usually call these packages `unstable`, so I think this should be `rapidjson-unstable`.
