From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pynndescent: 0.5.8 -> 0.5.10
Date: Thu, 24 Aug 2023 06:58:18 +0000
Message-ID: <248481.c1691114359@nixpkgs.nixlore.dev>
In-Reply-To: <248481@nixpkgs.nixlore.dev>
References: <248481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248481#issuecomment-1691114359
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect numba is the cause.
Another case is sparse, which causes a similar segmentation fault.
https://hydra.nixos.org/build/232432752
