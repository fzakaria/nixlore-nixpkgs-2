From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-brunch: unbreak
Date: Tue, 31 Oct 2023 04:34:27 +0000
Message-ID: <254408.c1786432259@nixpkgs.nixlore.dev>
In-Reply-To: <254408@nixpkgs.nixlore.dev>
References: <254408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254408#issuecomment-1786432259
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andys8 Thanks for releasing the new version.

It looks like git-brunch now builds on `haskell-updates`, so I've marked it unbroken in commit d9cc84954de4, which I've just pushed to https://github.com/NixOS/nixpkgs/pull/262645.

Also, I'd suggest you send a PR adding yourself as a maintainer for `git-brunch` if you'd like to see it always working in Nixpkgs.  We have a semi-automated system setup to ping maintainers when their packages stop building if they add themselves as maintainers:

https://github.com/NixOS/nixpkgs/blob/04ba740f89b23001077df136c216a885371533ad/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L148-L169

I'll go ahead and close this.
