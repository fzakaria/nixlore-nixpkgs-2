From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: allow hnix-store-{core,remote} 0.5
Date: Sun, 18 Jul 2021 09:44:47 +0000
Message-ID: <129634.c882030068@nixpkgs.nixlore.dev>
In-Reply-To: <129634@nixpkgs.nixlore.dev>
References: <129634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129634#issuecomment-882030068
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build haskellPackages.nix-linter haskellPackages.dhall-nix haskellPackages.dhall-nixpkgs haskellPackages.yarn2nix

(`update-nix-fetchgit` builds locally, but its test suite fails, I guess that is something @expipiplus1 can have a look at later.)
