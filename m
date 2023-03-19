From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Sun, 19 Mar 2023 10:31:50 +0000
Message-ID: <191229.rc1141326347@nixpkgs.nixlore.dev>
In-Reply-To: <191229.rc1141209839@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.rc1141209839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r1141326347
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -32,8 +32,8 @@ let
>    # "${mktplcRef.publisher}.${mktplcRef.name}".
>    #
>    baseExtensions = self: lib.mapAttrs (_n: lib.recurseIntoAttrs)
> -    {
> -      _1Password.op-vscode = buildVscodeMarketplaceExtension {
> +    ({

it isn’t, thanks for noticing
