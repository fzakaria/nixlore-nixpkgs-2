From: "ajeetdsouza" <ajeetdsouza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoxide: remove imports
Date: Thu, 15 Apr 2021 06:08:24 +0000
Message-ID: <119453.rc613780636@nixpkgs.nixlore.dev>
In-Reply-To: <119453.rc613776381@nixpkgs.nixlore.dev>
References: <119453@nixpkgs.nixlore.dev> <119453.rc613776381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119453#discussion_r613780636
X-GitHub-Login: ajeetdsouza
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

@cole-h thanks, fixed! Btw, do you know why `libiconv` is needed on macOS?
