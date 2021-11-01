From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Mon, 01 Nov 2021 06:20:51 +0000
Message-ID: <144076.c955966259@nixpkgs.nixlore.dev>
In-Reply-To: <144076@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#issuecomment-955966259
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this PR based on https://github.com/NixOS/nixpkgs/pull/142825 and must be rebased on `master` after https://github.com/NixOS/nixpkgs/pull/142825 is merged in.

This PR requires support for the `--fixed-output-derivations` flag to `dhall-to-nixpkgs`, which was added in https://github.com/dhall-lang/dhall-haskell/pull/2318 and hasn't been released to Hackage yet.
