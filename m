From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Sat, 18 Mar 2023 23:35:32 +0000
Message-ID: <191229.rc1141209839@nixpkgs.nixlore.dev>
In-Reply-To: <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r1141209839
X-GitHub-Login: superherointj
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

```suggestion
    {
```
Why `(` is necessary here?
