From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.1
Date: Sat, 20 May 2023 23:39:17 +0000
Message-ID: <222356.rc1199672930@nixpkgs.nixlore.dev>
In-Reply-To: <222356.rc1144105069@nixpkgs.nixlore.dev>
References: <222356@nixpkgs.nixlore.dev> <222356.rc1144105069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222356#discussion_r1199672930
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17300,6 +17300,8 @@ with pkgs;
>  
>    global = callPackage ../development/tools/misc/global { };
>  
> +  glualint = haskell.lib.compose.justStaticExecutables haskellPackages.glualint;

Thanks, that worked. I've made a new PR #233112 that incorporates the fix and uses the newest upstream version.
