From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2022.11.11881005 -> 2022.15.12711056
Date: Thu, 29 Sep 2022 15:44:10 +0000
Message-ID: <191145.rc983715666@nixpkgs.nixlore.dev>
In-Reply-To: <191145.rc983069841@nixpkgs.nixlore.dev>
References: <191145@nixpkgs.nixlore.dev> <191145.rc983069841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191145#discussion_r983715666
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
> @@ -41,7 +48,37 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> +    fi
> +  '';
> +
>    meta = with lib; {
> +    description = "A Visual Studio Code extension with rich support for the Python language";
> +    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.python";
> +    homepage = "https://github.com/Microsoft/vscode-python";
> +    changelog = "https://github.com/microsoft/vscode-python/releases";

https://github.com/microsoft/vscode-python/blob/2022.14.0/CHANGELOG.md

or

https://github.com/microsoft/vscode-python/releases/tag/2022.14.0

`2022.14.0` should reference to version dynamically. So it doesn't require update.
