From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lightgbm: fix build on darwin
Date: Thu, 25 May 2023 10:06:00 +0000
Message-ID: <233958.c1562635855@nixpkgs.nixlore.dev>
In-Reply-To: <233958@nixpkgs.nixlore.dev>
References: <233958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233958#issuecomment-1562635855
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233958` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.optuna
- python310Packages.optuna.dist

  4 packages built:

- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
