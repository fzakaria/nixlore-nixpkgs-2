From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt3: remove
Date: Fri, 05 Feb 2021 19:29:08 +0000
Message-ID: <112068.c774241324@nixpkgs.nixlore.dev>
In-Reply-To: <112068@nixpkgs.nixlore.dev>
References: <112068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112068#issuecomment-774241324
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not used by any other package, and has vulnerabilities.
> 
> ```
> anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/tools/graphics/lprof/default.nix:1:1 called without required argument 'qt3', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/lib/customisation.nix:69:16
> ```

Thanks. Removed lprof as well, it was broken since a while now.
