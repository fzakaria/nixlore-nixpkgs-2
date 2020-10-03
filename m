From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Sat, 03 Oct 2020 10:50:50 +0000
Message-ID: <99016.c703084489@nixpkgs.nixlore.dev>
In-Reply-To: <99016@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#issuecomment-703084489
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to see more people that are using photoprism in the Nix community! I've for a few months now had a private module for that https://github.com/andir/infra/blob/master/config/modules/photoprism.nix as well as an expression to package it: https://github.com/andir/infra/blob/master/nix/packages/photoprism/default.nix . Maybe this can be of value for this work here.

I didn't consider adding it to nixpkgs as I really dislike generating Nix code and checking that into the repo. I instead built (at first `ranz2nix` (https://github.com/andir/ranz2nix/ which eventually to) [`npmlock2nix`](https://github.com/andir/npmlock2nix/) which only requires the lock files and no generated nix expressions.


I'll try to give this PR a review in the next days as that would remove the sole maintenance burden from me. Thank you for the work so far! :+1:
