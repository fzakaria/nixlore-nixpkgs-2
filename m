From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add 2 new extensions
Date: Thu, 30 Mar 2023 00:27:51 +0000
Message-ID: <223717.rc1152615779@nixpkgs.nixlore.dev>
In-Reply-To: <223717.patch.809ba2e2a6a6@nixpkgs.nixlore.dev>
References: <223717@nixpkgs.nixlore.dev> <223717.patch.809ba2e2a6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223717#discussion_r1152615779
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1256,6 +1256,16 @@ let
> [...]
> +      github.vscode-github-actions = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscode-github-actions";
> +          publisher = "github";
> +          version = "0.25.3";
> +          sha256 = "sha256-0Ag+xXVt+WBfN+7VmWILYU4RsVs+CBDBpMfUTczDCkI=";
> +        };
> +        meta = { license = lib.licenses.mit; };

Please complete meta information:
* Start description as `A Visual Studio Code extension...`.
* Consider adding yourself as maintainer.
