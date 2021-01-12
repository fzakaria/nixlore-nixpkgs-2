From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Tue, 12 Jan 2021 10:58:46 +0000
Message-ID: <108978.c758578509@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-758578509
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An actual eval error will kill the evaluation. Note one should test pkgs/top-level/release.nix but also those under nixos/. Probably should write a section on this in the Nixpkgs manual.

`hydra-eval-jobs` exits 0 sometimes even when ofborg still finds evaluation errors.
