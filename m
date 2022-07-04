From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rresult: 0.6.0 -> 0.7.0
Date: Mon, 04 Jul 2022 16:07:29 +0000
Message-ID: <165097.c1173971392@nixpkgs.nixlore.dev>
In-Reply-To: <165097@nixpkgs.nixlore.dev>
References: <165097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165097#issuecomment-1173971392
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`ocamlPackages.yaml`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/yaml/default.nix) is failing, but it is fixed on newer versions (https://github.com/avsm/ocaml-yaml/releases/tag/v3.0.1) (by having `rresult` removed).
To fix it, I'll bump `ocamlPackages.yaml` version to `3.1`.

Once #180139 is merged. This PR needs to be rebased, and let's see how well it goes. :-)
