From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hyahtzee: un-mark as broken
Date: Sat, 01 May 2021 11:05:26 +0000
Message-ID: <121369.c830613767@nixpkgs.nixlore.dev>
In-Reply-To: <121369@nixpkgs.nixlore.dev>
References: <121369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121369#issuecomment-830613767
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To test the package, I manually changed hackage-packages.nix and set `broken` to `false`.

btw, you can use `env NIXPKGS_ALLOW_BROKEN=1 nix-build -A my-attr` or `nix-build --arg config "{ allowBroken = true; }" -A my-attr` instead.
