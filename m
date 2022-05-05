From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.radicale_infcloud: 2017-07-27 -> 2022-04-18
Date: Thu, 05 May 2022 16:49:39 +0000
Message-ID: <157922.c1118818707@nixpkgs.nixlore.dev>
In-Reply-To: <157922@nixpkgs.nixlore.dev>
References: <157922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157922#issuecomment-1118818707
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped to latest upstream master and rebased ontop of latest Nixpkgs master.
Still the build problem for `python310Packages.radicale_infcloud` persists. I think the problem is that we only build radicale for Python 3.9.

What would be a good solution here? Should we overwrite radicale's python3 in propagatedBuildInputs or should we move radicale into python3Packages?
