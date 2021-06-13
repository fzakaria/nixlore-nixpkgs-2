From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Sun, 13 Jun 2021 01:41:52 +0000
Message-ID: <126674.c860137017@nixpkgs.nixlore.dev>
In-Reply-To: <126674@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#issuecomment-860137017
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cdepillabout can you post our projected TOC in the comments here?

We had a video chat about what sections we want in our documentation.

So far, these sections have been completed in this PR:

- overview and introduction
- haskellPackages.mkDerivation (documented all arguments)

Here are the sections that are left to do, along with who volunteered to write them:

- running cabal2nix and packaging your own packages (this is section in old manual as well?), callHackage (@maralorn)
- section on overriding (@sternenseemann)
- patch nix-doc to generate documentation from haskell.lib
- document dev environment stuff shell.nix generation, env passthru, shellFor, developPackage
- HLS (@maralorn)
- contributing (@cdepillabout during zurihac?)
  - fixing a broken package
  - regenerate hackage2nix, as well as how the package set is generated in general
  - what do maintainers do
- FAQs / How-To
- reference
  - how does NIX_GHC work? (@maralorn)
  - IFD helpers (callCabal2nix, callHackage, callHackageDirect, etc)

Keep in mind that this is a very rough list, so there is likely to be big changes and reorganization.

---------------------------------------------

Another important thing is that @maralorn suggested we follow the Divio documentation system: https://documentation.divio.com/

We should keep these four types of documentation in mind as we are writing this manual.
