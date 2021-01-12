From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Tue, 12 Jan 2021 07:37:41 +0000
Message-ID: <108978.c758468321@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-758468321
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And how do we know that there's an issue, given that loads of packages fail to evaluate (e.g. unfree and broken)? Is there some pattern that's easily greppable for? Running hydra-eval-jobs -I . pkgs/top-level/release.nix gave me more than 1.6 million lines of output, after filtering out all the broken and unfree packages.

An actual eval error will kill the evaluation. Note one should test `pkgs/top-level/release.nix` but also those under `nixos/`. Probably should write a section on this in the Nixpkgs manual.
