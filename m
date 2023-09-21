From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_legacy470: fix hash
Date: Thu, 21 Sep 2023 20:52:13 +0000
Message-ID: <256555.r1638685784@nixpkgs.nixlore.dev>
In-Reply-To: <256555@nixpkgs.nixlore.dev>
References: <256555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256555#pullrequestreview-1638685784
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like I made a mistake in thinking I could `nix-prefetch-url` the patch files. Looks like `fetchpatch` does some post-processing that results in a different hash.

@smunix sorry for any confusion I might've caused

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
