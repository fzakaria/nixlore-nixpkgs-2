From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 28 Sep 2022 09:48:09 +0000
Message-ID: <191171.c1260661610@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1260661610
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even worse, this apparently disallows a perfectly valid (in nixpkgs) extra attribute used for constructing channels in Hydra:

https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/build-support/release/default.nix#L116

This breaks every channel setup in Hydra instances.
