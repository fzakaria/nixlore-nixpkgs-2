From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.lightgbm: 3.3.5 -> 4.0.0; enable cuda support
Date: Fri, 18 Aug 2023 12:03:47 +0000
Message-ID: <249919.c1683819598@nixpkgs.nixlore.dev>
In-Reply-To: <249919@nixpkgs.nixlore.dev>
References: <249919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249919#issuecomment-1683819598
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249919 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.optuna
- python310Packages.optuna.dist
- python311Packages.optuna
- python311Packages.optuna.dist

  2 packages failed to build:

- python310Packages.shap
- python310Packages.shap.dist

  4 packages built:

- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
