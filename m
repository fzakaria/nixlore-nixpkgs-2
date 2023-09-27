From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: mangle store paths in /etc/postfix/makedefs.out
Date: Wed, 27 Sep 2023 17:00:32 +0000
Message-ID: <257376.c1737770274@nixpkgs.nixlore.dev>
In-Reply-To: <257376@nixpkgs.nixlore.dev>
References: <257376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257376#issuecomment-1737770274
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this file (and some others) should be moved to a `doc` output and located in `/usr/share/`. Note on debian, this file is located in [`/usr/share/postfix/makedefs.out`](https://packages.debian.org/bookworm/amd64/postfix/filelist).

However, your PR is already an good improvement so i approve it as it is.
