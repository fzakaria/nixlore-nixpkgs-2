From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corefonts: fix hash mismatch update
Date: Sat, 19 Sep 2020 14:58:38 +0000
Message-ID: <98122.c695232304@nixpkgs.nixlore.dev>
In-Reply-To: <98122@nixpkgs.nixlore.dev>
References: <98122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98122#issuecomment-695232304
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw @danieidk I'm not entirely sure but I think this might need to be backported to release. But I'm not completely sure about that.

Since it this is a fixed-output derivation and the Nix binary cache has never been garbage collected, this should continue to work. Though I think it's worth backporting, it's a bug and the backport is unlikely to break anything.
