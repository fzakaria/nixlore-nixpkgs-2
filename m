From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.PowerShell: init at 2022.7.2
Date: Sun, 31 Jul 2022 14:20:10 +0000
Message-ID: <182817.rc933994276@nixpkgs.nixlore.dev>
In-Reply-To: <182817.patch.fbf4f7dcc072@nixpkgs.nixlore.dev>
References: <182817@nixpkgs.nixlore.dev> <182817.patch.fbf4f7dcc072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182817#discussion_r933994276
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1674,6 +1674,22 @@ let
> [...]
> +      ms-vscode.PowerShell = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "PowerShell";
> +          publisher = "ms-vscode";
> +          version = "2022.6.3";
> +          sha256 = "sha256-P8kakmpT3yAkKFroKttiLOV7PneOIoQOEtwImPIDHQY=";
> +        };
> +        meta = {

```suggestion
        meta = with lib; {
```
