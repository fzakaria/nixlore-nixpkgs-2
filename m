From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-checksums: 0.1.5 -> 0.1.7
Date: Mon, 08 Jun 2020 18:38:21 +0000
Message-ID: <89580.r426511222@nixpkgs.nixlore.dev>
In-Reply-To: <89580@nixpkgs.nixlore.dev>
References: <89580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89580#pullrequestreview-426511222
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/89580
2 packages blacklisted:
tests.nixos-functions.nixos-test tests.nixos-functions.nixosTest-test

3 packages failed to build:
hydra-unstable nix-exec python38Packages.nixpkgs

49 packages built:
aws-c-event-stream aws-checksums aws-sdk-cpp bundix cabal2nix cachix common-updater-scripts crystal2nix dep2nix disnix disnixos fusionInventory go2nix haskellPackages.cachix haskellPackages.nix-paths hydra-migration lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info nix nix-build-uncached nix-bundle nix-direnv nix-du nix-index nix-pin nix-plugins nix-prefetch nix-prefetch-bzr nix-prefetch-cvs nix-prefetch-docker nix-prefetch-git nix-prefetch-hg nix-prefetch-scripts nix-prefetch-svn nix-serve nix-update nix-update-source nixFlakes nixUnstable nixos-generators nixos-shell nixpkgs-review nixui pantheon.nixpkgs-github-update python37Packages.nixpkgs python37Packages.pythonix python38Packages.pythonix vgo2nix vulnix
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
