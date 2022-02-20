From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: fix tests on Darwin
Date: Sun, 20 Feb 2022 04:18:01 +0000
Message-ID: <160959.c1046159839@nixpkgs.nixlore.dev>
In-Reply-To: <160959@nixpkgs.nixlore.dev>
References: <160959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160959#issuecomment-1046159839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `python3Packages.aiohttp` just not build on Darwin before this change? In that case I think we can let it go to master cause there are zero rebuilds on Linux.
