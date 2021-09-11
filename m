From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.4_=E2=86=92_4.4.1?=
Date: Sat, 11 Sep 2021 14:57:52 +0000
Message-ID: <137387.c917420968@nixpkgs.nixlore.dev>
In-Reply-To: <137387@nixpkgs.nixlore.dev>
References: <137387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137387#issuecomment-917420968
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns Since https://github.com/ccache/ccache/issues/916, homebrew is now running the whole test suite without any failures: https://github.com/Homebrew/homebrew-core/pull/83900 .

I'm going to spend a bit more time trying to figure out how to get the failing tests passing in the Nix build, but I don't think that should block this PR.
