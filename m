From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.formulahendry.auto-rename-tag: init at 0.1.5
Date: Fri, 08 Jan 2021 07:50:59 +0000
Message-ID: <108733.rc553790509@nixpkgs.nixlore.dev>
In-Reply-To: <108733.patch.623bc4704d63@nixpkgs.nixlore.dev>
References: <108733@nixpkgs.nixlore.dev> <108733.patch.623bc4704d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108733#discussion_r553790509
X-GitHub-Login: fabaff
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

The latest release seems to be [0.1.6](https://github.com/formulahendry/vscode-auto-rename-tag/blob/master/CHANGELOG.md#016-2021-01-06).
