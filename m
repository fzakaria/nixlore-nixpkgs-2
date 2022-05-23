From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 23 May 2022 11:23:10 +0000
Message-ID: <173218.c1134549029@nixpkgs.nixlore.dev>
In-Reply-To: <173218@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#issuecomment-1134549029
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think hydra is important enough to be updated in parallel to nix, so not pinning it would make sure of that.

No, Hydra's development is generally based on an old version of Nix because Nix's development disregards Hydra. Hydra upstream pinned Nix 2.4 until recently. And the Hydra packaging in Nixpkgs is even less important than Hydra itself (hydra.nixos.org runs on Hydra master via flakes). :(
