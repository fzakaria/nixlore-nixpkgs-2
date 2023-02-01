From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.mpi4py` fails tests with segfault on unstable
Date: Wed, 01 Feb 2023 13:09:58 +0000
Message-ID: <212220.c1412033328@nixpkgs.nixlore.dev>
In-Reply-To: <212220@nixpkgs.nixlore.dev>
References: <212220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212220#issuecomment-1412033328
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke I agree, that we should update libfabric at some point, but at least we have everything in a well working state right now.  IMHO that should have higher priority than updating at any cost.
I would expect that we can either find a proper solution to fix the problem or that, ideally, libfabric is fixed upstream. Is someone willing to report this issue upstream?
