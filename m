From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Wed, 20 Oct 2021 09:32:16 +0000
Message-ID: <142319.c947492649@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-947492649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/development/node-packages/node-env.nix:3:1 called without required argument 'writeShellScript', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/tools/networking/airfield/node.nix:8:13
```

This file https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/airfield/node.nix needs updating, too because it somehow hijacks nodePackages one.

Otherwise this gets a LGTM when it evals.
