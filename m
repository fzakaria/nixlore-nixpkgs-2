From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.azdavis.millet: init at 0.3.5
Date: Fri, 26 Aug 2022 02:56:12 +0000
Message-ID: <187819.rc955602244@nixpkgs.nixlore.dev>
In-Reply-To: <187819.patch.ed775257a0a2@nixpkgs.nixlore.dev>
References: <187819@nixpkgs.nixlore.dev> <187819.patch.ed775257a0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187819#discussion_r955602244
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -311,6 +312,26 @@ let
>          };
>        };
>  
> +      azdavis.millet = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "Millet";
> +          publisher = "azdavis";
> +          version = "0.3.3";

```suggestion
          version = "0.3.5";
```
