From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update python310Packages.{dask, distributed, awkward, awkward-cpp, dask-awkward, dask-gateway-server}
Date: Sun, 22 Oct 2023 15:19:49 +0000
Message-ID: <256140.c1774121809@nixpkgs.nixlore.dev>
In-Reply-To: <256140@nixpkgs.nixlore.dev>
References: <256140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256140#issuecomment-1774121809
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dask` builds fine when I update `pandas` to `2.1.1`.
I opened a [PR](https://github.com/NixOS/nixpkgs/pull/262752) to do so but I am afraid that it triggers too many rebuild for a merge on `master` :/
