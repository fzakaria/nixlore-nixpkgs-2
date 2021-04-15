From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoxide: remove imports
Date: Thu, 15 Apr 2021 05:57:24 +0000
Message-ID: <119453.rc613776381@nixpkgs.nixlore.dev>
In-Reply-To: <119453.patch.4b667f7e34de@nixpkgs.nixlore.dev>
References: <119453@nixpkgs.nixlore.dev> <119453.patch.4b667f7e34de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119453#discussion_r613776381
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -27,22 +20,7 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    fish
> -    powershell
> -    shellcheck
> -    shfmt
> -    xonsh
> -    zsh
> -  ];
> +  doCheck = true;

`doCheck` defaults to `true` :)

```suggestion
```
