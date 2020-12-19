From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpd2: 1.0.0 -> 2.0.1
Date: Sat, 19 Dec 2020 21:10:19 +0000
Message-ID: <107215.c748525398@nixpkgs.nixlore.dev>
In-Reply-To: <107215@nixpkgs.nixlore.dev>
References: <107215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107215#issuecomment-748525398
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107215` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clerk

  11 packages built:

- beets
- mpdris2
- poezio
- python37Packages.mpd2
- python37Packages.poezio
- python38Packages.mpd2
- python39Packages.mpd2
- python39Packages.poezio
- qtile
- rofi-mpd
- sonata

Clerk fails like so:

> ERROR: Package 'python-mpd2' requires a different Python: 2.7.18 not in '>=3.6'
