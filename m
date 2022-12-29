From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove `inherit (darwin)` in all-packages.nix
Date: Thu, 29 Dec 2022 17:41:30 +0000
Message-ID: <207899.rc1059077618@nixpkgs.nixlore.dev>
In-Reply-To: <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
References: <207899@nixpkgs.nixlore.dev> <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207899#discussion_r1059077618
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -306,16 +300,14 @@ with pkgs;
> [...]
> +  binserve = callPackage ../servers/binserve { };
>  
>    bootstrap-studio = callPackage ../development/web/bootstrap-studio {};
>  
>    breakpad = callPackage ../development/misc/breakpad { };
>  
>    brev-cli = callPackage ../development/misc/brev-cli {
> -    buildGoModule = buildGo118Module; # build fails with 1.19

unrelated change
