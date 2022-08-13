From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Sat, 13 Aug 2022 18:08:08 +0000
Message-ID: <185824.c1214199844@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1214199844
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, `verda` should already be resolved given it's a dependency.

It'a now a development dependency, which node2nix does not support using when deploying a collection of packages.

There are two cleaner/more proper/more future proof ways that we can fix this, one which would require adding a new feature to node2nix, and one that would require restructuring this package a bit. I'm going to lean towards the second one (generating a `node-packages.nix` expression for the package) for now, though, so we can get this merged sooner.

@otavio Do you mind if I push this work to your branch? Thanks!
