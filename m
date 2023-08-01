From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mskelton.npm-outdated: init at 2.2.0
Date: Tue, 01 Aug 2023 15:39:56 +0000
Message-ID: <241790.rc1280828280@nixpkgs.nixlore.dev>
In-Reply-To: <241790.rc1279625523@nixpkgs.nixlore.dev>
References: <241790@nixpkgs.nixlore.dev> <241790.rc1279625523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241790#discussion_r1280828280
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2456,6 +2456,18 @@ let
> [...]
> +      mskelton.npm-outdated = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "npm-outdated";
> +          publisher = "mskelton";
> +          version = "2.2.0";
> +          sha256 = "sha256-kHItIlTW+PIVXrLgzdGAoPeR6sWKuKl/QyJ5+TIv3/E=";
> +        };
> +        meta = {

Thank you very much !
