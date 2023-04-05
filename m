From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Wed, 05 Apr 2023 05:01:51 +0000
Message-ID: <224150.c1496920015@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1496920015
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224150 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python310Packages.xgboost
- python310Packages.xgboost.dist
- python311Packages.xgboost
- python311Packages.xgboost.dist
- xgboost (xgboostWithCuda)
