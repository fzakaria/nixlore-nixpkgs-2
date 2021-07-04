From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.14.1 -> 0.15.0
Date: Sun, 04 Jul 2021 01:26:12 +0000
Message-ID: <129191.c873496656@nixpkgs.nixlore.dev>
In-Reply-To: <129191@nixpkgs.nixlore.dev>
References: <129191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129191#issuecomment-873496656
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The listed maintainer has the say when it comes to styling
> 
> Maintainer does not really grant you any special role, duties or responsibilities. Some people have strong feelings about this but usually I would just merge this as is without any intervention.

Unless this changed and I'm not aware, that's actually not true. The listed maintainers both have a burden to actually maintain the package (for example by getting notified/pinged/cc'd on every single issue involving the package) and have the privilege of choosing how the Nix code looks.

You seem to be suggesting that being listed as a maintainer of a package is essentially meaningless, and I do not think that is true. For as long as I have contributed to the project it has been the case that reformatting a derivation that you do not "own" (i.e. explicitly maintain) is considered in poor taste / to be avoided.

Regardless, if your goal is to "bump a package" you should do only as much as you require to achieve that. Reformatting stuff detracts from the goal of your PR. If you are dead set on changing how the package was written, then just put that in a separate commit.
