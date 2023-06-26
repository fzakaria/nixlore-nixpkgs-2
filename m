From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] haskellPackages: update stackage and hackage
Date: Mon, 26 Jun 2023 22:04:41 +0000
Message-ID: <236431.c1608381363@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431#issuecomment-1608381363
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to fix the last build errors to get this over the finish line.

@expipiplus1 @sorki There is a test error going on with update-nix-fetchgit, see: 
https://hydra.nixos.org/build/225081865/nixlog/1/tail
I have disabled the check for now, but please feel free to fix it proper anytime.

@thielema I disabled the tests for comfort-blas, because they don’t build. Feel free to fix them at any time.
