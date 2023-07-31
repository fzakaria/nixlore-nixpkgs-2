From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.scikit-build-core: 0.2.0 -> 0.4.8
Date: Mon, 31 Jul 2023 10:42:32 +0000
Message-ID: <246143.c1658117066@nixpkgs.nixlore.dev>
In-Reply-To: <246143@nixpkgs.nixlore.dev>
References: <246143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246143#issuecomment-1658117066
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled some tests because the build failure on linux was caused by network access using pip.

coffea, laszip and laspy seem to be broken regardless of this update.
https://hydra.nixos.org/eval/1798015?filter=coffea&compare=1798007&full=#tabs-still-fail
https://hydra.nixos.org/eval/1798015?filter=laszip&compare=1798007&full=#tabs-still-fail
https://hydra.nixos.org/eval/1798015?filter=laspy&compare=1798007&full=#tabs-still-fail
