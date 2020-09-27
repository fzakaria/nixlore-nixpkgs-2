From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fsspec: fix tests on darwin, 0.7.4 -> 0.8.3
Date: Sun, 27 Sep 2020 18:59:33 +0000
Message-ID: <98932.c699674158@nixpkgs.nixlore.dev>
In-Reply-To: <98932@nixpkgs.nixlore.dev>
References: <98932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98932#issuecomment-699674158
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if ofborg can build dask, then I'm fine with this. The test suite uses pytest-xdist, and might just be failing from high core count.

@GrahamcOfBorg build python37Packages.dask
@GrahamcOfBorg build python3Packages.dask
