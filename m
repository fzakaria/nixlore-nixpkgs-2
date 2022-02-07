From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Mon, 07 Feb 2022 07:56:03 +0000
Message-ID: <134917.c1031169196@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-1031169196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a few fixes into master to shrink this branch size a bit:
- 1923c51c0ae cdesktopenv: fix build on upcoming binutils-2.36 (#146750)
- 1561c366ab9 libAfterImage: fix binutils-2.36 compatibility (#147617)
- d793cbc4aa4 nx-libs: fix build on upcoming binutils-2.36
- 5da59495a3a afterstep: fix build on upcoming binutils-2.36

One more PR is in flight:
- [x] https://github.com/NixOS/nixpkgs/pull/146927

Worth rebasing this PR against some recent state? I could try to chip at a few more failures. They don't seem to be numerous.
