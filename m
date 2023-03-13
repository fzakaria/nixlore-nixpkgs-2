From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Mon, 13 Mar 2023 11:45:32 +0000
Message-ID: <220894.c1465993373@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1465993373
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer `ocaml_5` pointing to `ocaml_5_x` => `ocaml-ng.ocamlPackages_5.ocaml`

~~Then, `ocamlPackages_latest` points to `ocamlPackages_5`.~~

Update:  `ocamlPackages_latest` is not needed, because default is latest, default actually needs a bump.
