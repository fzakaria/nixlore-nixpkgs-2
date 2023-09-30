From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jax requires jaxlib at runtime
Date: Sat, 30 Sep 2023 00:24:00 +0000
Message-ID: <258089.c1741601408@nixpkgs.nixlore.dev>
In-Reply-To: <258089@nixpkgs.nixlore.dev>
References: <258089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258089#issuecomment-1741601408
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unaware of the specs of your nixpkgs-upkeep builders, but the ideal outcome would be to have it cached on cache.nixos.org.

Agreed, and it is currently cached on cache.nixos.org. nixpkgs-upkeep helps to alert me when it fails to build -- either by me merging something silly or something in the dependency closure breaking.
