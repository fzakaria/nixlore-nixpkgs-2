From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kitty:_0.18.1_=E2=86=92_0.18.2?=
Date: Thu, 30 Jul 2020 21:02:25 +0000
Message-ID: <94240.c666697255@nixpkgs.nixlore.dev>
In-Reply-To: <94240@nixpkgs.nixlore.dev>
References: <94240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94240#issuecomment-666697255
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this problem could also happen in other environments when running the tests with kitty not in the path or in `kitty/launcher`, see https://github.com/kovidgoyal/kitty/issues/2881 for example. For nixpkgs as well it's only a problem when running the tests as far as I know.
I made a PR in https://github.com/kovidgoyal/kitty/pull/2885, which I expect to be reviewed and hopefully merged in a couple hours.
