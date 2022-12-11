From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Sun, 11 Dec 2022 12:44:23 +0000
Message-ID: <205080.rc1045227668@nixpkgs.nixlore.dev>
In-Reply-To: <205080.patch.6d9914617f5c@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev> <205080.patch.6d9914617f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#discussion_r1045227668
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -5,6 +5,8 @@ let
>      src,
>      # Same as "Unique Identifier" on the extension's web page.
>      # For the moment, only serve as unique extension dir.
> +    vscodeExtPublisher,
> +    vscodeExtName,

These item are not set for some extensions not built with `extensionsFromVscodeMarketplace`. We should either extract them from `vscodeExtUniqueId` or add them to those extensions.
