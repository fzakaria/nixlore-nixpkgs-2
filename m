From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.c2hsc: apply patchto find gcc
Date: Fri, 05 Jun 2020 01:05:02 +0000
Message-ID: <89488.r424932628@nixpkgs.nixlore.dev>
In-Reply-To: <89488@nixpkgs.nixlore.dev>
References: <89488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89488#pullrequestreview-424932628
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you rebase this on the `haskell-updates` branch?

Also, you're correct.  `c2hsc` needs to be removed from the broken packages section in pkgs/development/haskell-modules/configuration-hackage2nix.yaml.
