From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.reactive-banana: specify dependency versions
Date: Sun, 06 Jun 2021 02:00:04 +0000
Message-ID: <125893.c855323737@nixpkgs.nixlore.dev>
In-Reply-To: <125893@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893#issuecomment-855323737
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ErnestKz! Welcome to haskellPackages. Thank you for trying to fix stuff. I have two tipps for you:

1. Have you tried a `reactive-banana = doJailbreak super.reactive-banana` override? That just overrides the version bounds given for the dependencies and often that already fixes a build.
2. The video is a bit out-dated. To regenerate the hackage-packages.nix after a config change just run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` from the root of the nixpkgs repo.

Let us know how it goes!
