From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genpass: 0.5.1 -> 0.5.14
Date: Sat, 12 Aug 2023 05:24:59 +0000
Message-ID: <248619.rc1292081468@nixpkgs.nixlore.dev>
In-Reply-To: <248619.patch.5873b652eee5@nixpkgs.nixlore.dev>
References: <248619@nixpkgs.nixlore.dev> <248619.patch.5873b652eee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248619#discussion_r1292081468
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/genpass/default.nix b/pkgs/tools/security/genpass/default.nix
> @@ -7,15 +7,15 @@
>  }:
>  rustPlatform.buildRustPackage rec {
>    pname = "genpass";
> -  version = "0.5.1";
> +  version = "0.5.14";
>  
>    src = fetchgit {
>      url = "https://git.sr.ht/~cyplo/genpass";

I think the latest version is [v0.5.27](https://git.cyplo.dev/cyplo/genpass/releases/tag/v0.5.27), since upstream moved to its own Gitea instance https://git.cyplo.dev/cyplo/genpass
