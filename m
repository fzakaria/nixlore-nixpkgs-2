From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.{nbclassic,notebook-shim,notebook,einops,xarray-einstats,arviz}: unbreak
Date: Sun, 15 Jan 2023 05:47:42 +0000
Message-ID: <210823.c1383063187@nixpkgs.nixlore.dev>
In-Reply-To: <210823@nixpkgs.nixlore.dev>
References: <210823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210823#issuecomment-1383063187
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.aesara` (and hence `pymc`) is now broken as well as its tests fail due to a disagreement with `jax`, which is quite suspicious.
