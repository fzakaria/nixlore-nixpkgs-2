From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: bootstrap riscv64 (Step 2)
Date: Mon, 29 Nov 2021 22:16:00 +0000
Message-ID: <147942.c982073823@nixpkgs.nixlore.dev>
In-Reply-To: <147942@nixpkgs.nixlore.dev>
References: <147942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147942#issuecomment-982073823
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested, but I think the `-fopenmp` problem described [here](https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-854220074) still exists. Could you confirm? I have [a naive fix](https://github.com/zhaofengli/nixpkgs/commit/eb33a990d39e5684c0a91bcf77123163b1123c0d) but would be nice if we can find a better way.
