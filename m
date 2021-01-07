From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.mikestead.dotenv: Add dotenv extension
Date: Thu, 07 Jan 2021 14:58:59 +0000
Message-ID: <108679.rc553380173@nixpkgs.nixlore.dev>
In-Reply-To: <108679.patch.eee253f7d07c@nixpkgs.nixlore.dev>
References: <108679@nixpkgs.nixlore.dev> <108679.patch.eee253f7d07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108679#discussion_r553380173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -155,6 +155,18 @@ let
>          };
>        };
>  
> +      mikestead.dotenv = pkgs.vscode-utils.buildVscodeMarketplaceExtension {

```suggestion
      mikestead.dotenv = buildVscodeMarketplaceExtension {
```
