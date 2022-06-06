From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python310Packages.fsspec: 2022.3.0 -> 2022.5.0, python310Packages.dask: 2022.02.1 -> 2022.05.0
Date: Mon, 06 Jun 2022 16:42:30 +0000
Message-ID: <174098.c1147654706@nixpkgs.nixlore.dev>
In-Reply-To: <174098@nixpkgs.nixlore.dev>
References: <174098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174098#issuecomment-1147654706
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should throw this also onto python-updates.

Would make sense as some of the failures seem `jaxlib`-related (missing CPU support while running `nix-review` locally) and could mask other issues.
