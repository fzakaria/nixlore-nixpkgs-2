From: "tomhoule" <tomhoule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 4.6.0 -> 4.6.1
Date: Mon, 21 Nov 2022 07:18:31 +0000
Message-ID: <201285.rc1027649384@nixpkgs.nixlore.dev>
In-Reply-To: <201285.rc1027179957@nixpkgs.nixlore.dev>
References: <201285@nixpkgs.nixlore.dev> <201285.rc1027179957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201285#discussion_r1027649384
X-GitHub-Login: tomhoule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -13,7 +13,7 @@
>  # function correctly.
>  rustPlatform.buildRustPackage rec {
>    pname = "prisma-engines";
> -  version = "4.6.0";
> +  version = "4.6.1";
>  
>    src = fetchFromGitHub {

Do you mean the hash on line 22? I think it doesn't need to be updated because the Cargo dependencies are exactly the same as in 4.6.0.
