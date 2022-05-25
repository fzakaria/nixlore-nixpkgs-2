From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 25 May 2022 11:37:42 +0000
Message-ID: <120479.c1137132959@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1137132959
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you're right, the nixpkgs-review shell has both Python 3.9 and 3.10 and that causes problems. [#150972 (comment)](https://github.com/NixOS/nixpkgs/pull/150972#issuecomment-1029543308) provides a good description of the problem. You can test the manim binary by passing `-p manim` to nixpkgs-review.

i guess you mean passing `-p manim` to **nix-shell** not `nixpkgs-review` ?! *my* nixpkgs-review does not have a -p option. but anyhow, this i already knew and did before. running manim from `nix-shell -p manim` and `results/bin/manim` after `nix-build` in my nixpkgs-repo works fine.
