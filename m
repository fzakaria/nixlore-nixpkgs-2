From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip: 23.0.1 -> 23.1
Date: Fri, 21 Apr 2023 01:55:37 +0000
Message-ID: <227367.c1517147150@nixpkgs.nixlore.dev>
In-Reply-To: <227367@nixpkgs.nixlore.dev>
References: <227367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227367#issuecomment-1517147150
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build -E 'with import <nixpkgs> {}; python3Packages.callPackage ./default.nix {}'`

The `nixpkgs` implicitly called here is the one registered as a channel on your PC, and I don't know when that was.
If you want to use the nixpkgs from the current branch, you need `-I nixpkgs=root/of/nixpkgs`.
Or just `nix-build -A python3Packages.pip` is fine, and I use this one.
