From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 28 Sep 2022 10:10:04 +0000
Message-ID: <191171.c1260686184@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1260686184
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The TVL CI system (which is used by, well, TVL, and quite a few companies using Nix) uses `meta.ci` as the key under which CI for a target is controlled. As sterni points out, it's also used in Hydra instances.

Other Nix-based CI systems might also do something like this.
