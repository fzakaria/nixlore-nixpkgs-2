From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.arp: 2.3.1 -> 2.3.2
Date: Sat, 12 Jun 2021 11:59:55 +0000
Message-ID: <125887.c860043706@nixpkgs.nixlore.dev>
In-Reply-To: <125887@nixpkgs.nixlore.dev>
References: <125887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125887#issuecomment-860043706
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please refrain from alphasorting the nix expressions in the future? This will most likely never be a requirement in nixpkgs and doing it after the fact just makes the life of reviewers harder who have to dig through the diff to verify that indeed nothing has been changed or deleted.

Note that `mirage-random` on CheckInputs was duplicated. (It showed up on reorder.)
But I can do no reorder. That is always easier. :-)
