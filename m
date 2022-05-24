From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us killed by SIGILL
Date: Tue, 24 May 2022 10:06:43 +0000
Message-ID: <174147.c1135705294@nixpkgs.nixlore.dev>
In-Reply-To: <174147@nixpkgs.nixlore.dev>
References: <174147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174147#issuecomment-1135705294
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see this on my system using the version from nixpkgs fa585a07f65f4ee954758c67db6c75463a6f6560.

It's expected that bb17d93a56ae3bc47255c6f2136f56afee87d231 would not launch (it's fixed by the commits after). These should really have been one commit, or in another order to allow bisection, but oh well.
