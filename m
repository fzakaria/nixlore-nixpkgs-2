From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.hydras: 0.4 -> 0.5
Date: Tue, 19 Oct 2021 08:34:24 +0000
Message-ID: <142071.c946486555@nixpkgs.nixlore.dev>
In-Reply-To: <142071@nixpkgs.nixlore.dev>
References: <142071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142071#issuecomment-946486555
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In mathcomp there are two additional packages: a `mathcomp-single` package and a `mathcomp` meta-package, additionally all packages inside mathcomp are co-generated, i.e. there is a nix function that builds derivations:
https://github.com/NixOS/nixpkgs/blob/5193b0da80e702570684a545cb8a83991d4d9adf/pkgs/development/coq-modules/mathcomp/default.nix#L45
