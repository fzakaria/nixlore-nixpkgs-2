From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: improve ABI name detection
Date: Sun, 02 Jul 2023 03:44:03 +0000
Message-ID: <210035.c1616339340@nixpkgs.nixlore.dev>
In-Reply-To: <210035@nixpkgs.nixlore.dev>
References: <210035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210035#issuecomment-1616339340
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `musleabihf`, which needs to be mapped to `gnueabihf`.

Seriously?  Python calls all Linux platforms `-gnu` even if they don't use the GNU C Library?

I mean given the state of the Python ecosystem I'm willing to believe this, but it just sounds so totally crazy that I wanted to double-check.  Is there some documentation of this weirdness somewhere?
