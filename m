From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update misleading checkPhase
Date: Sun, 09 Oct 2022 21:18:20 +0000
Message-ID: <188522.c1272629992@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522#issuecomment-1272629992
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > R packages, sadly, aren't built as part of trunk: [`master`/pkgs/top-level/release.nix#L211](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix?rgh-link-date=2022-08-28T22%3A36%3A49Z#L211). R-updates is the only branch that's built by hydra.
> 
> Why though? Sounds overly complicated to me.

 Historical, they were disabled in trunk in 2016 due to limited hydra resources: https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3bb. If there are sufficient resources now it would be great to re-enable them as this would benefit many users.
