From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring the Haskell documentation back into nixpkgs
Date: Fri, 20 Aug 2021 08:28:09 +0000
Message-ID: <121403.c902527555@nixpkgs.nixlore.dev>
In-Reply-To: <121403@nixpkgs.nixlore.dev>
References: <121403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121403#issuecomment-902527555
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In our last meeting, we came up with a very rough table of contents for a new set of documentation.  We all volunteered to do different sections:

- need to document contributing process for maintainers
- lucas started PR
  - going over cabal4nix and update it for our new stuff
  - started redoing documentation from scratch
  - done:
    - overview and introduction
    - haskellPackages.mkDerivation (documented all arguments)
  - todo:
    - running cabal2nix and packaging your own packages (this is section in old manual as well?), callHackage (malte)
    - section on overriding (lucas)
    - patch nix-doc to generate documentation from haskell.lib
    - document dev environment stuff shell.nix generation, env passthru, shellFor, developPackage
    - HLS (malte)
    - contributing (dennis zurihac?)
      - fixing a broken package
      - regenerate hackage2nix, as well as how the package set is generated in general
      - what do maintainers do
    - FAQs / How-To
    - reference
      - how does `NIX_GHC` work? (malte)
      - IFD (callCabal2nix, callHackage, callHackageDirect)
