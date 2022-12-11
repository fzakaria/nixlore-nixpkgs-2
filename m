From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Sun, 11 Dec 2022 12:57:46 +0000
Message-ID: <205080.rc1045229693@nixpkgs.nixlore.dev>
In-Reply-To: <205080.rc1045227668@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev> <205080.rc1045227668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#discussion_r1045229693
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

Maybe all extensions should define `mktplcRef`.
