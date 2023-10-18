From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update python310Packages.{dask, distributed, awkward, awkward-cpp, dask-awkward, dask-gateway-server}
Date: Wed, 18 Oct 2023 21:25:24 +0000
Message-ID: <256140.c1769345101@nixpkgs.nixlore.dev>
In-Reply-To: <256140@nixpkgs.nixlore.dev>
References: <256140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256140#issuecomment-1769345101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.caffeWithCuda` is also broken on `master` (same error).

This PR fixes a bunch of packages. I had to group several into this single PR because they depend on each other and this was the only way to get a clean `nixpkgs-review`.
