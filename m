From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: adds support for windows games
Date: Thu, 13 Jan 2022 17:21:05 +0000
Message-ID: <154238.c1012345432@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238#issuecomment-1012345432
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a huge fan either:

- it pulls a lot of extra dependencies
- I did some tests installing Windows games from GOG from minigalaxy. Lutris works a lot better to manage this.

# not usable
- banished: can't install
- final doom: run dosbox and nothing else happening
- anomaly defenders: can't install
- rollercoaster tycoon 2: fail to install
- return of the obra din: install and run but after the intro text the game stops responding
- return to castle wolfenstein: doesn't run
- unreal gold: can't install

# playable

- heroes 3 complete edition: it works
- shadowground survivor: it works
- torchlight: it works
- skyshine's bedlam: it works
- teleglitch: it works
- aquanox 2: it works

I didn't try AAA games because they are too long to install for me for testing purposes, but I suppose without a dxvk wine they are not playable either.

I'm not opposed to add Wine support though, but we have to keep in mind it will give a bad experience for most users.
