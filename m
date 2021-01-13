From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding new VSCode extensions
Date: Wed, 13 Jan 2021 00:05:33 +0000
Message-ID: <109120.rc556176912@nixpkgs.nixlore.dev>
In-Reply-To: <109120.patch.7addd1f0d23a@nixpkgs.nixlore.dev>
References: <109120@nixpkgs.nixlore.dev> <109120.patch.7addd1f0d23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109120#discussion_r556176912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -87,6 +87,40 @@ let
>          };
>        };
>  
> +      donjayamanne.githistory = buildVscodeMarketplaceExtension {
> +        meta = with lib; {

Normally meta is at the end of the package definition. I think I would like to maintain this here. Feels a bit nity but it should make treewide changes easier because you can assume a structure.
