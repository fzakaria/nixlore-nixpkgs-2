From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spectral-cube: fix dependencies
Date: Mon, 10 Oct 2022 07:27:22 +0000
Message-ID: <194642.c1272887443@nixpkgs.nixlore.dev>
In-Reply-To: <194642@nixpkgs.nixlore.dev>
References: <194642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194642#issuecomment-1272887443
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, `dask` [fails to build on arch64-linux](https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.dask.aarch64-linux), but this is not related to this PR.
