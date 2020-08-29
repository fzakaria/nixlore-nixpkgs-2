From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sat, 29 Aug 2020 11:29:41 +0000
Message-ID: <96388.c683277815@nixpkgs.nixlore.dev>
In-Reply-To: <96388@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#issuecomment-683277815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> make install doesn't work on Darwin, and the Makefile seems redundant too since it's essentially a single shell script.

Yeah, you are right. I was a bit lazy when packaging.

> Also can you make this PR one commit?

Done and force pushed.

Thanks for the great feedback.

I also did another test with ``nix-shell -A somafm-cli --pure`` and with network and it still works great.
