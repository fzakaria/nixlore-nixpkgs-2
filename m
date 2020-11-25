From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: make buildable by Hydra
Date: Wed, 25 Nov 2020 07:30:26 +0000
Message-ID: <104375.c733521933@nixpkgs.nixlore.dev>
In-Reply-To: <104375@nixpkgs.nixlore.dev>
References: <104375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104375#issuecomment-733521933
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah Hey, sorry for the confusion here.

The `pkgs/development/haskell-modules/hackage-packages.nix` file is automatically generated using the settings in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` on the `haskell-updates` branch (and then merged into `master`).

However, after we split off a release, we no longer automatically regenerate/update the `pkgs/development/haskell-modules/hackage-packages.nix` file, so it is necessary to edit it directly.  This only applies for the release branches though.
