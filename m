From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Mon, 18 Jul 2022 21:36:01 +0000
Message-ID: <126674.rc923880453@nixpkgs.nixlore.dev>
In-Reply-To: <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r923880453
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +pkgs.haskellPackages.callPackage ./my-project.nix { }
> +```
> +
> +Using `nix-build default.nix` we can now build our project, but we can also
> +enter a shell with all the package's dependencies available using `nix-shell
> +-A env default.nix`. If you have `cabal-install` installed globally, it'll work
> +inside the shell as expected.
> +

Can the shellFor part have it’s own sub(sub)section?
