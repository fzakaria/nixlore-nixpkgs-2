From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.elmtooling.elm-ls-vscode: init at 2.0.1
Date: Wed, 27 Jan 2021 15:16:11 +0000
Message-ID: <110788.rc565391229@nixpkgs.nixlore.dev>
In-Reply-To: <110788.rc563930829@nixpkgs.nixlore.dev>
References: <110788@nixpkgs.nixlore.dev> <110788.rc563930829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110788#discussion_r565391229
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -189,6 +189,23 @@ let
> [...]
> +      elmtooling.elm-ls-vscode = buildVscodeMarketplaceExtension {
> +        meta = with lib; {
> +          changelog = "https://marketplace.visualstudio.com/items/Elmtooling.elm-ls-vscode/changelog";
> +          description = "Elm language server";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Elmtooling.elm-ls-vscode";
> +          homepage = "https://github.com/elm-tooling/elm-language-client-vscode";
> +          license = licenses.mit;
> +          maintainers = with maintainers; [ mcwitt ];

@SuperSandro2000 thanks, fixed!
