From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding new VSCode extensions
Date: Tue, 12 Jan 2021 17:05:55 +0000
Message-ID: <109120.rc555932965@nixpkgs.nixlore.dev>
In-Reply-To: <109120.patch.7addd1f0d23a@nixpkgs.nixlore.dev>
References: <109120@nixpkgs.nixlore.dev> <109120.patch.7addd1f0d23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109120#discussion_r555932965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -143,6 +211,23 @@ let
>          };
>        };
>  
> +      freebroccolo.reasonml = buildVscodeMarketplaceExtension {
> +        meta = with stdenv.lib; {

```suggestion
        meta = with lib; {
```
