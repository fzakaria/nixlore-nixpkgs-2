From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: wrap binaries to add libexec to path
Date: Sat, 16 Oct 2021 10:48:04 +0000
Message-ID: <141774.c944896369@nixpkgs.nixlore.dev>
In-Reply-To: <141774@nixpkgs.nixlore.dev>
References: <141774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141774#issuecomment-944896369
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely not `uptime`/`uname`.

The change does not look _that_ good because the daemon already does the same change to `$PATH`…

You could check out the PR branch and build from there and test. I guess.
