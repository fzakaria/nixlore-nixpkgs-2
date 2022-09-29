From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2022.11.11881005 -> 2022.15.12711056
Date: Thu, 29 Sep 2022 17:07:06 +0000
Message-ID: <191145.rc983813189@nixpkgs.nixlore.dev>
In-Reply-To: <191145.rc983069841@nixpkgs.nixlore.dev>
References: <191145@nixpkgs.nixlore.dev> <191145.rc983069841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191145#discussion_r983813189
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

> But we don't have a 2022.14.0 version. shrug

That was just an example.
