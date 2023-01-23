From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.mpi4py` fails tests with segfault on unstable
Date: Mon, 23 Jan 2023 13:59:46 +0000
Message-ID: <212220.c1400396516@nixpkgs.nixlore.dev>
In-Reply-To: <212220@nixpkgs.nixlore.dev>
References: <212220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212220#issuecomment-1400396516
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried `libfabric-1.16.x`: it does not segfault, but it causes the `mpi4py` test to hang. ~~However, with the latest version from `libfabric`'s master branch it works again.~~
