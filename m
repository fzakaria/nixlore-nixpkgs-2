From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 4.6.0 -> 4.6.1
Date: Sun, 20 Nov 2022 03:27:28 +0000
Message-ID: <201285.rc1027179957@nixpkgs.nixlore.dev>
In-Reply-To: <201285.patch.0c23d8e94ff1@nixpkgs.nixlore.dev>
References: <201285@nixpkgs.nixlore.dev> <201285.patch.0c23d8e94ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201285#discussion_r1027179957
X-GitHub-Login: bobby285271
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

Shall we also update sha256 here?
