From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sat, 13 Feb 2021 07:34:35 +0000
Message-ID: <112972.rc575634635@nixpkgs.nixlore.dev>
In-Reply-To: <112972.rc575632484@nixpkgs.nixlore.dev>
References: <112972@nixpkgs.nixlore.dev> <112972.rc575632484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972#discussion_r575634635
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  python3Packages,
> +  coreutils,
> +  nix-prefetch-git,
> +  jq,
> +  nodePackages
> +}:

`pkgs` is taken by `node-env.nix`, so can't get around it unfortunately
