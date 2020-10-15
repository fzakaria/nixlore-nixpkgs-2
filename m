From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.optparse-applicative: Fix for compgen error
Date: Thu, 15 Oct 2020 01:16:39 +0000
Message-ID: <100515.c708824485@nixpkgs.nixlore.dev>
In-Reply-To: <100515@nixpkgs.nixlore.dev>
References: <100515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100515#issuecomment-708824485
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thanks for fixing this.  I think I've run into this in the past and not realized what was happening.

Would you be able to rebase this on the `haskell-updates` branch?  Also, do you have a specific command in mind that I'd be able to test this with?  I imagine I'd just have to do something like `nix-shell -p haskellPackages.some-command` and then try the bash completion?
