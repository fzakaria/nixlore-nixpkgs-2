From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.4_=E2=86=92_4.4.1?=
Date: Sun, 12 Sep 2021 23:17:37 +0000
Message-ID: <137387.c917729667@nixpkgs.nixlore.dev>
In-Reply-To: <137387@nixpkgs.nixlore.dev>
References: <137387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137387#issuecomment-917729667
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the test is failing because some files aren't being removed from the cache based on mtime. I wonder why that would be an issue on your machine and hydra, but not mine :confused:.

I'm using the sandbox, but maybe there's a difference between Nix stable & unstable?
