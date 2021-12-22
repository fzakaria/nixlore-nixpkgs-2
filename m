From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: make sure all GHCs are added to packages.json
Date: Wed, 22 Dec 2021 20:00:26 +0000
Message-ID: <151563.c999829596@nixpkgs.nixlore.dev>
In-Reply-To: <151563@nixpkgs.nixlore.dev>
References: <151563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151563#issuecomment-999829596
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first recuresIntoAttrs is superflous though as every top-level attr in that attrset has it applied already.

That is not the case, as far as I can tell, neither `ocaml-ng` nor `haskell` have it by default.

> I tried applying the same for emacs.pkgs but that didn't work for some reason. Any idea why?

I suspect `nix-env` will never check the attributes of a derivation, but would need to check the code.
