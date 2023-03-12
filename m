From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Sun, 12 Mar 2023 21:35:45 +0000
Message-ID: <220894.c1465305895@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1465305895
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, good - I built locally with `nix-build $NIXPKGS -A ocaml_5` and it succeeded:

```
gabriel@Gabriels-MacBook-Air> ls -ld result
lrwxr-xr-x  1 gabriel  wheel  55 Mar 12 17:30 result -> /nix/store/w1fajhvfkhma5g5d1m62iqjnag46n78h-ocaml-5.0.0
gabriel@Gabriels-MacBook-Air> result/bin/ocaml
OCaml version 5.0.0
Enter #help;; for help.

# ^D
```

> I'm a bit hesitant to refer to OCaml 5.0 as 5, since backward compatibility of 4.x is a joke to me. I'm not well-informed of the actual situation, though.

How about `ocaml_50`, meaning OCaml 5.0, instead? That is how the Nix Python ecosystem does it.
