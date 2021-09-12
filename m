From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.4_=E2=86=92_4.4.1?=
Date: Sun, 12 Sep 2021 23:06:42 +0000
Message-ID: <137387.c917727513@nixpkgs.nixlore.dev>
In-Reply-To: <137387@nixpkgs.nixlore.dev>
References: <137387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137387#issuecomment-917727513
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that's really weird, that test has never failed on my machine. I just tried rebuilding it with `--check` and it's still producing `/nix/store/s2c18blkq3znvcxqlqyqj5njz9ahmaj5-ccache-4.4.1` without any problems.

Maybe there's some kind of race condition? I'm good with disabling it though.
