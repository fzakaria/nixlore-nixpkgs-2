From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Mon, 28 Feb 2022 20:22:42 +0000
Message-ID: <160978.rc816223294@nixpkgs.nixlore.dev>
In-Reply-To: <160978.rc815509254@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev> <160978.rc815509254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#discussion_r816223294
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -28,2174 +28,7 @@ let
> [...]
> -        meta = {
> -          license = lib.licenses.mit;
> -        };
> -      };
> -    };
> +    (callPackage ./_maintainers/generated.nix { inherit buildVscodeMarketplaceExtension; });
> 
>    aliases = self: super: {

yes, I was planning on something similar, will do
