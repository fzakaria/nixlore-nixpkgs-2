From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: set "meta.platforms = platforms.unix"
Date: Wed, 10 Nov 2021 13:46:05 +0000
Message-ID: <144668.c965179942@nixpkgs.nixlore.dev>
In-Reply-To: <144668@nixpkgs.nixlore.dev>
References: <144668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144668#issuecomment-965179942
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:

```
$ nix build ".#legacyPackages.aarch64-darwin.perceptualdiff"
error: Package ‘perceptualdiff-2.1’ in /nix/store/53pqwnngja6hc5cag26dckdi30np4xff-source/pkgs/tools/graphics/perceptualdiff/default.nix:18 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
