From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.notifications-tray-icon: mark as unbroken
Date: Mon, 02 Aug 2021 08:58:11 +0000
Message-ID: <132361.c890853034@nixpkgs.nixlore.dev>
In-Reply-To: <132361@nixpkgs.nixlore.dev>
References: <132361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132361#issuecomment-890853034
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah. Is this not the right way to make this PR

It'd be best if you target this against `haskell-updates` which is the branch where we update our hackage / stackage snapshots and stabilize the update.

Also note that you can use `./maintainers/scripts/haskell/regenerate-hackage-packages.nix` to apply your configuration changes for local testing (which you may also commit of course).
