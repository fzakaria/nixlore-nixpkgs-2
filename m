From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Wed, 15 Mar 2023 11:16:30 +0000
Message-ID: <220894.c1469818191@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1469818191
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, the `ocamlPackages_latest` set is not yet “usable” (those who want to use it definitely can, but they ask for it explicitly). It seems complete waste to ask Hydra to (attempt to) build it.

Building the next version of `ocamlPackages` on Hydra can save a lot of time and energy for users who want to try something new, and for developers who want to fix things here and there. `python311Packages` [had over 4900 failures](https://hydra.nixos.org/eval/1789236?filter=python311Packages&compare=1789223&full=#tabs-still-fail) on Hydra when it was first added, and is definitely not usable in the sense of having few build failures; adding `ocamlPackages_5_0` can't do much worse.

> Also, motivated contributors may try to improve the `ocamlPackages_5_0` set: `ounit2` needs a release, `lwt` needs some work, etc.

I'm just afraid that it is hard for contributors to see exactly which packages are broken on `ocamlPackages_5_0`, without someone explicitly mentioning them somewhere.
