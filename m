From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.67.1 -> 1.68.1
Date: Mon, 31 Jul 2023 16:30:24 +0000
Message-ID: <220373.c1658733612@nixpkgs.nixlore.dev>
In-Reply-To: <220373@nixpkgs.nixlore.dev>
References: <220373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220373#issuecomment-1658733612
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dzmitry-lahoda You're about 6 months late to this discussion, but we talked about this issue (as well as the best way to handle it) for months. This isn't a breakage on our part, but Cargo's. See #217084, #221716, and the minimal discussion in these comments (starting [here](https://github.com/NixOS/nixpkgs/pull/220373#pullrequestreview-1333563168)) for more information.

If you're working with a local project that doesn't have the limitations of Nixpkgs, just use `importCargoLock` or another solution that parses your `Cargo.lock`, like you probably should have been doing anyways.

I'd appreciate it if you did a tad bit of research (such as even reading the comments on this PR) before assuming that we didn't put in the work to solve this issue, or that we never noticed it.
