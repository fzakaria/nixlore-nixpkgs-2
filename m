From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.Gleam.gleam: init at 1.3.0
Date: Thu, 10 Jun 2021 18:59:11 +0000
Message-ID: <126329.rc649445848@nixpkgs.nixlore.dev>
In-Reply-To: <126329.patch.50aee36dfd31@nixpkgs.nixlore.dev>
References: <126329@nixpkgs.nixlore.dev> <126329.patch.50aee36dfd31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126329#discussion_r649445848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -524,6 +524,15 @@ let
>          };
>        };
>  
> +      Gleam.gleam = buildVscodeMarketplaceExtension {

```suggestion
      gleam.gleam = buildVscodeMarketplaceExtension {
```
