From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.octavius: 0.2.0 -> 1.2.2
Date: Mon, 07 Jun 2021 20:33:13 +0000
Message-ID: <125891.c856237177@nixpkgs.nixlore.dev>
In-Reply-To: <125891@nixpkgs.nixlore.dev>
References: <125891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125891#issuecomment-856237177
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks a few things (e.g., `ocaml-ng.ocamlPackages_4_07.core`).

```
$ nix build .#ocaml-ng.ocamlPackages_4_07.core
       > Error: Version 2.8 of dune is not supported.
       > Supported versions:
       > - 0.0
       > - 1.0 to 1.11
```

I'm not familiar with how old versions work. I'm not sure what I did wrong. Still trying to understand this. Any help is appreciated.
