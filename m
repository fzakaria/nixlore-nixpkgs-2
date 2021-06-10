From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.Gleam.gleam: init at 1.3.0
Date: Thu, 10 Jun 2021 18:59:15 +0000
Message-ID: <126329.rc649445905@nixpkgs.nixlore.dev>
In-Reply-To: <126329.patch.50aee36dfd31@nixpkgs.nixlore.dev>
References: <126329@nixpkgs.nixlore.dev> <126329.patch.50aee36dfd31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126329#discussion_r649445905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -524,6 +524,15 @@ let
> [...]
>  
> +      Gleam.gleam = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "gleam";
> +          publisher = "Gleam";
> +          version = "1.3.0";
> +          sha256 = "sha256-w/DvNFZ4mEyaQhSh1m1idovzw/qegxPKUdKdq8qjpu0=";
> +        };

Missing meta.
