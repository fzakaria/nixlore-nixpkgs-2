From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Sun, 12 Mar 2023 21:17:28 +0000
Message-ID: <220894.c1465302022@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1465302022
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on Mac aarch64, but looking at Hydra that was already the case for ocaml https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ocaml.aarch64-darwin.

Result of `nixpkgs-review pr 220894` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ocaml_5
