From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pillow & python3Packages.pillow-simd: Fix cross compilation
Date: Tue, 15 Aug 2023 04:25:06 +0000
Message-ID: <249136.r1577948717@nixpkgs.nixlore.dev>
In-Reply-To: <249136@nixpkgs.nixlore.dev>
References: <249136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249136#pullrequestreview-1577948717
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Confirmed this fixes cross-compiling for `armv7l`. 

bdf1a96570808dc9e11cfbb1ffa5b8a7ff001e2d (from https://github.com/NixOS/nixpkgs/pull/244135) changed pillow's format from `setuptools` to `pyproject`. Other packages in that same PR added `setuptools` to `nativeBuildInputs` for this purpose, so I think you are in the clear.

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
