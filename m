From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding new VSCode extensions
Date: Wed, 13 Jan 2021 06:57:54 +0000
Message-ID: <109120.rc556299349@nixpkgs.nixlore.dev>
In-Reply-To: <109120.rc556176912@nixpkgs.nixlore.dev>
References: <109120@nixpkgs.nixlore.dev> <109120.rc556176912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109120#discussion_r556299349
X-GitHub-Login: jonringer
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

eventually I would like for the vscode plugins to relfect vim plugins, and just have an occasional `./update.sh` ran to bump them.
