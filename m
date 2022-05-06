From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] haskellPackages: update stackage and hackage
Date: Fri, 06 May 2022 04:16:09 +0000
Message-ID: <171099.c1119245314@nixpkgs.nixlore.dev>
In-Reply-To: <171099@nixpkgs.nixlore.dev>
References: <171099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171099#issuecomment-1119245314
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like I had a similar idea. I should have coordinated. How can I help?

We try and get at least one update every 2 weeks, this involves bumping the snapshot, and fixing anything in the `mergeable` set which breaks.

One good way to help would be to add yourself as a maintainer for some packages in `/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml`, that way if anything breaks on an update you'll be pinged and have an opportunity to fix it.
