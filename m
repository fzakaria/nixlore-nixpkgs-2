From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 14 Sep 2022 02:23:04 +0000
Message-ID: <189539.rc970246596@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962186637@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962186637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r970246596
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, ...
> +} @ args:
> +
> +assert npmDepsHash != "";
> +
> +let
> +  npmDeps = fetchNpmDeps {
> +    inherit src srcs sourceRoot patches;

After talking in private about this, Ivar realized she was confused about what this was for, so I'm resolving this.
