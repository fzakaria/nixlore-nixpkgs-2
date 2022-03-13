From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: use dune_2 by default
Date: Sun, 13 Mar 2022 17:15:59 +0000
Message-ID: <164007.r908164157@nixpkgs.nixlore.dev>
In-Reply-To: <164007@nixpkgs.nixlore.dev>
References: <164007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164007#pullrequestreview-908164157
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to a quick grep `pkgs/development/ocaml-modules/reason-native/console.nix` also relies on the default value, did you check whether it still works with dune 2?

Other than that, the change seems to be in order, although I did not do any builds to check for regressions.
