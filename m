From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: Add passthru printing test
Date: Thu, 20 Jan 2022 10:53:30 +0000
Message-ID: <154138.c1017363767@nixpkgs.nixlore.dev>
In-Reply-To: <154138@nixpkgs.nixlore.dev>
References: <154138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154138#issuecomment-1017363767
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Cannot nix-instantiate `cups.passthru.tests' because:
error: undefined variable 'nixosTests' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/misc/cups/default.nix:137:26
```

You need to add `nixosTests` to the arguments
