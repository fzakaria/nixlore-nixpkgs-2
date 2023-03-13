From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Mon, 13 Mar 2023 15:56:17 +0000
Message-ID: <220894.c1466417138@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1466417138
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem I am trying to solve with this PR is for Ocaml 5.0 to show up in this search https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=ocaml

> Could we instead just drop the ocaml-ng prefix so that we have ocamlPackages_5_0 etc? seems like the ng part is what's confusing

are you suggesting:

in [pkgs/top-level/all-packages.nix](https://github.com/NixOS/nixpkgs/pull/220894/files/7c933b61db67c8c8f7b9416abfefc09b27a6a66c#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22)
```
ocamlPackages_5_0 = ocaml-ng.ocamlPackages_5_0;
```

edited to correct typo
