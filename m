From: "duzun" <duzun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Sat, 27 Nov 2021 17:28:54 +0000
Message-ID: <146384.c980739231@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-980739231
X-GitHub-Login: duzun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msackman Here are my [bcache scripts](https://github.com/duzun/bcache-scripts).

I would use my [bcache-flush](https://github.com/duzun/bcache-scripts/blob/main/bcache-flush) script for suspend.
Though, during my experience with bcache in writeback mode for the last about a year, my system was going to sleep and coming back with no issue. I'm not sure whether is was going to hibernation (two desktop PCs, one working 24/24).
