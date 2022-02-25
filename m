From: "drmrcol" <drmrcol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsPackages.map` fails due to hash mismatch
Date: Fri, 25 Feb 2022 13:31:54 +0000
Message-ID: <161544.c1050856687@nixpkgs.nixlore.dev>
In-Reply-To: <161544@nixpkgs.nixlore.dev>
References: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544#issuecomment-1050856687
X-GitHub-Login: drmrcol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres, I'm afraid that the issue have not been fixed. https://github.com/NixOS/nixpkgs/pull/161753 did not contain update to the relevant emacs package (map).

See the hashes from both branches:
- https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L2332 has 1vy231m2fm5cgz5nib14ib7ifprajhnbmzf6x4id48h2491m1n24
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L2422 has 1zj0y3nvkrd2v43za214xr3h9z6wyp7r5s6nf5g1pj272yb871d1

thx in advance
