From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: 0.3.2 -> 0.3.6
Date: Sun, 17 Oct 2021 19:18:23 +0000
Message-ID: <141787.rc730462978@nixpkgs.nixlore.dev>
In-Reply-To: <141787.patch.39b8cfebeda1@nixpkgs.nixlore.dev>
References: <141787@nixpkgs.nixlore.dev> <141787.patch.39b8cfebeda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141787#discussion_r730462978
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -44,14 +39,15 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    preCheck = ''
> -    # Tests require path to git.
> +    export RUST_BACKTRACE=1

This is presumably a debug remnant?
