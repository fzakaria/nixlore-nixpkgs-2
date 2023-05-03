From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-lmdb: unbreak
Date: Wed, 03 May 2023 11:47:36 +0000
Message-ID: <229606.c1532886736@nixpkgs.nixlore.dev>
In-Reply-To: <229606@nixpkgs.nixlore.dev>
References: <229606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229606#issuecomment-1532886736
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Huh, I am just realizing that I oversaw something with the previous PR for streamly-archive. Overrides which are permanently required like the pkgs.libarchive and pkgs.lmdb belong into configuration-nix.nix, overrides which are only temporary and concern only the current versions of the package set belong into configuration-common.nix. Can you please split the override into the two files accordingly?

Otherwise, this looks fine.
