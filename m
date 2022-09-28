From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Wed, 28 Sep 2022 04:35:28 +0000
Message-ID: <192886.c1260376339@nixpkgs.nixlore.dev>
In-Reply-To: <192886@nixpkgs.nixlore.dev>
References: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886#issuecomment-1260376339
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that solution with `nix-env -i` would still require a rebuild when your channels updated and a dependency changed.

IIRC packages installed through `nix-env -i` don't get updated with `nixos-rebuild` but with `nix-env -u` instead, and their channels are typically separated (system vs. per-user). But yeah, this does not solve the problem, it just reduces its frequency to as low as such that it is not annoying, I think.
