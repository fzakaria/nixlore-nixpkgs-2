From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update misleading checkPhase
Date: Sun, 28 Aug 2022 22:36:49 +0000
Message-ID: <188522.c1229568664@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522#issuecomment-1229568664
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

R packages, sadly, aren't built as part of trunk: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L211. R-updates is the only branch that's built by hydra.

I think we should take this opportunity to create a working checkPhase. We can wait say a month and do it at the same time as bumping the package set.
