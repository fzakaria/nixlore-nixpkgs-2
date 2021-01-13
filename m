From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding new VSCode extensions
Date: Wed, 13 Jan 2021 08:15:06 +0000
Message-ID: <109120.rc556334119@nixpkgs.nixlore.dev>
In-Reply-To: <109120.rc556176912@nixpkgs.nixlore.dev>
References: <109120@nixpkgs.nixlore.dev> <109120.rc556176912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109120#discussion_r556334119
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

> I do not know or I do not understand what "treewide changes" mean. Can you elaborate more about it so I can better understand it?

If we want to change something about all vscode extensions for example. I think we should just ignore this for now and if we convert it to a generator which is a way better idea here, then the problem just goes away.
