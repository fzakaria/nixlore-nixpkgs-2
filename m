From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_x265:_3.4_=E2=86=92_3.5?=
Date: Mon, 07 Feb 2022 11:21:21 +0000
Message-ID: <154347.c1031356369@nixpkgs.nixlore.dev>
In-Reply-To: <154347@nixpkgs.nixlore.dev>
References: <154347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154347#issuecomment-1031356369
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at Homebrew formula, they don't use nasm on aarch64 Darwin:
https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/x265.rb#L21

Which means no ASM on this platform, which means there is nothing to test.

So I believe simply disabling the unit tests on this platform as done in https://github.com/vs49688/nixpkgs/commit/9b93014f5260ded20d77308808c69719b6d16ce2 in indeed the valid approach.
