From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode python
Date: Sat, 08 May 2021 16:13:44 +0000
Message-ID: <121072.rc628768072@nixpkgs.nixlore.dev>
In-Reply-To: <121072.patch.b71773ee0762@nixpkgs.nixlore.dev>
References: <121072@nixpkgs.nixlore.dev> <121072.patch.b71773ee0762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121072#discussion_r628768072
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -718,6 +724,18 @@ let
>          };
>        };
>  
> +      ms-toolsai.jupyter = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "jupyter";
> +          publisher = "ms-toolsai";
> +          version = "2021.5.745244803";

This is now 2021.6.819764235
