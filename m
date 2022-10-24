From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.360 -> 0.363
Date: Mon, 24 Oct 2022 12:55:51 +0000
Message-ID: <197538.c1288992689@nixpkgs.nixlore.dev>
In-Reply-To: <197538@nixpkgs.nixlore.dev>
References: <197538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197538#issuecomment-1288992689
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This change may be affected by https://github.com/NixOS/nix/issues/6572.

`nix-shell -I nixpkgs=... -p hwdata` correctly produces the expected files in `/nix/store/acgi1g8vkllzmlhvi8kla0n0qga853hk-hwdata-0.363`, however it warns `build input /nix/store/5w9wnk36rx4ycyg2p7hf034yviphk9x2-hwdata-0.363 does not exist` and pciutils for instance requires the files to be in the latter location instead of the former.

I don't know how to debug this.
