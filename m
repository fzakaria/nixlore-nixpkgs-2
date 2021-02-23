From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.dracula-theme.theme-dracula: init at 2.22.3
Date: Tue, 23 Feb 2021 08:44:51 +0000
Message-ID: <114032.rc580854851@nixpkgs.nixlore.dev>
In-Reply-To: <114032.patch.65379ace0496@nixpkgs.nixlore.dev>
References: <114032@nixpkgs.nixlore.dev> <114032.patch.65379ace0496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114032#discussion_r580854851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -189,6 +189,22 @@ let
>          };
>        };
>  
> +      dracula-theme.theme-dracula = buildVscodeMarketplaceExtension {
> +        meta = with lib; {

Please put meta last.
