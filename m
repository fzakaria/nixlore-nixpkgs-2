From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: use python3Packages instead of python3.pkgs
Date: Sat, 23 Sep 2023 09:05:56 +0000
Message-ID: <256816.c1732260774@nixpkgs.nixlore.dev>
In-Reply-To: <256816@nixpkgs.nixlore.dev>
References: <256816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256816#issuecomment-1732260774
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moving those is a separate issue to the usage of python3.pkgs

We may see it that way, but for anyone learning about the ecosystem I think that would not hold.

> There are packages currently being added that use python3.pkgs because of the documentation

> pyrhon3Packages.withPackages does not make sense

Why not? How would you suggest to override the package set *and* create an environment. `overrideScope` will need to work together with `withPackages`.
