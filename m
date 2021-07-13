From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a nixpkgs-unstable-darwin channel
Date: Tue, 13 Jul 2021 06:29:07 +0000
Message-ID: <107466.c878815930@nixpkgs.nixlore.dev>
In-Reply-To: <107466@nixpkgs.nixlore.dev>
References: <107466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107466#issuecomment-878815930
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current status, for reference:
 - [nixpkgs-unstable-aarch64-darwin](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-aarch64-darwin) jobset just for the new platform; _IIRC `@grahamc` was worried about impact of having a huge all-containing nixpkgs jobset_
 - [nixpkgs-21.05-darwin](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-21.05-darwin) containing both
 - no channel blockers from aarch64-darwin for now; the `nixpkgs-21.05-darwin` should just wait for its builds to finish and bump even if all are failures (though big regressions on 21.05 seem rather unlikely)
    _Extending `darwin-tested` job in `pkgs/top-level/release.nix` should be fairly simple, if people are interested in that property._
 - aarch64-darwin seems to be perhaps the least over-loaded platform on Hydra (subjectively, long term)
