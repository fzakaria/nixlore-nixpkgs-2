From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ms-toolsai.jupyter: 2021.5.745244803 -> 2021.9.1101343141
Date: Mon, 18 Oct 2021 13:45:33 +0000
Message-ID: <141772.rc730938057@nixpkgs.nixlore.dev>
In-Reply-To: <141772.patch.91b025199acc@nixpkgs.nixlore.dev>
References: <141772@nixpkgs.nixlore.dev> <141772.patch.91b025199acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141772#discussion_r730938057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix b/pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, vscode-utils, jq, moreutils }:
> +
> +let
> +  inherit (vscode-utils) buildVscodeMarketplaceExtension;
> +
> +
> +in buildVscodeMarketplaceExtension {

```suggestion

in buildVscodeMarketplaceExtension {
```
