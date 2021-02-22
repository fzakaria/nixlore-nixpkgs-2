From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.emmanuelbeziat.vscode-great-icons: Init at 2.1.64
Date: Mon, 22 Feb 2021 17:18:44 +0000
Message-ID: <113984.rc580432620@nixpkgs.nixlore.dev>
In-Reply-To: <113984.patch.b06cc178e101@nixpkgs.nixlore.dev>
References: <113984@nixpkgs.nixlore.dev> <113984.patch.b06cc178e101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113984#discussion_r580432620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -218,6 +218,18 @@ let
> [...]
> +      emmanuelbeziat.vscode-great-icons = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscode-great-icons";
> +          publisher = "emmanuelbeziat";
> +          version = "2.1.64";
> +          sha256 = "sha256-qsL1vWiEAYeWkMDNSrr1yzg0QxroEQQeznoDL3Ujy/o=";
> +        };
> +        meta = {

```suggestion
        meta = with lib; {
```
