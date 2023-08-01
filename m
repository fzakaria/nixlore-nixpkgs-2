From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mskelton.npm-outdated: init at 2.2.0
Date: Tue, 01 Aug 2023 15:33:12 +0000
Message-ID: <241790.rc1280819871@nixpkgs.nixlore.dev>
In-Reply-To: <241790.rc1279625523@nixpkgs.nixlore.dev>
References: <241790@nixpkgs.nixlore.dev> <241790.rc1279625523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241790#discussion_r1280819871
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

Definitely better... now you need to squash your commits so that the PR contains only one commit and it's good to go. Thanks !
