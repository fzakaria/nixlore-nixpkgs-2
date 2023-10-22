From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update python310Packages.{dask, distributed, awkward, awkward-cpp, dask-awkward, dask-gateway-server}
Date: Sun, 22 Oct 2023 15:37:17 +0000
Message-ID: <256140.c1774125811@nixpkgs.nixlore.dev>
In-Reply-To: <256140@nixpkgs.nixlore.dev>
References: <256140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256140#issuecomment-1774125811
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, it seems that the pandas update has broken 2 tests of dask...

These tests seem to fail in FutureWarning. How about disabling them for now?
