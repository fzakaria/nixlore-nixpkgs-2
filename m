From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Sun, 12 Feb 2023 21:15:52 +0000
Message-ID: <213896.c1427134777@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1427134777
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need step 3, actually. Could you make a commit with the results of steps 2 and 4, so that this PR actually updates Agda?

As a nice side-effect of using `Agda` rather than `Agda_2_6_3`, we get the [`-foptimise-heavily`](https://github.com/NixOS/nixpkgs/blob/d92f1f04cd14ba2217f7184a8da724a5a2a13086/pkgs/development/haskell-modules/configuration-nix.nix#L899-L902) override, which only applies to `Agda` (ideally such flags would be set at the level of hackage2nix so that they apply to all versions...) (or maybe we should move configuration-nix.nix later in the fixed point?)
