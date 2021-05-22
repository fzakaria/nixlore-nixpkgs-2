From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.update-nix-fetchgit: fix with hnix 0.13
Date: Sat, 22 May 2021 06:03:50 +0000
Message-ID: <123354.c846356881@nixpkgs.nixlore.dev>
In-Reply-To: <123354@nixpkgs.nixlore.dev>
References: <123354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123354#issuecomment-846356881
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be reverted for the time being and either an older hnix used or the package marked as broken, please?

Yeah, that should be fine.  Feel free to send a PR doing either one of these to the `haskell-updates` branch.

I recommend also backporting the same PR to the `release-21.05` branch after the branch-off.
