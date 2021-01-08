From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.formulahendry.auto-rename-tag: init at 0.1.5
Date: Fri, 08 Jan 2021 08:38:30 +0000
Message-ID: <108733.rc553809061@nixpkgs.nixlore.dev>
In-Reply-To: <108733.rc553790509@nixpkgs.nixlore.dev>
References: <108733@nixpkgs.nixlore.dev> <108733.rc553790509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108733#discussion_r553809061
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -107,6 +107,18 @@ let
>          };
>        };
>  
> +      formulahendry.auto-rename-tag = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "auto-rename-tag";
> +          publisher = "formulahendry";
> +          version = "0.1.5";

My bad came out 2 days ago and VSCode hasn't given me the update yet. Should be fine now.
