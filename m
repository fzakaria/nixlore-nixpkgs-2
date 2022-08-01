From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.PowerShell: init at 2022.7.2
Date: Mon, 01 Aug 2022 23:30:38 +0000
Message-ID: <182817.rc934992050@nixpkgs.nixlore.dev>
In-Reply-To: <182817.patch.fbf4f7dcc072@nixpkgs.nixlore.dev>
References: <182817@nixpkgs.nixlore.dev> <182817.patch.fbf4f7dcc072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182817#discussion_r934992050
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1674,6 +1674,22 @@ let
>  
>        ms-vscode.cpptools = callPackage ./cpptools { };
>  
> +      ms-vscode.PowerShell = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "PowerShell";
> +          publisher = "ms-vscode";
> +          version = "2022.6.3";

```suggestion
          version = "2022.7.2";
```
