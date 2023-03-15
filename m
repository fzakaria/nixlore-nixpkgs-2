From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 15 Mar 2023 21:44:38 +0000
Message-ID: <209870.c1470886402@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1470886402
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi, do you mind if I defer the symlink issue to a separate PR after this one? I agree it is a good idea, but the replacement does not immediately work (see commit [404155c](https://github.com/NixOS/nixpkgs/commit/404155c6acfa59456aebe6156b22fe385e7dec6f) which failed CI). I will hunt down the root cause but I would really like to not have this PR blocked while I do that.

Yeah, we can leave symlinking cleanup out of scope of this PR. I suggest adding a TODO to clean it later.

One more thing from the past comments: I vaguely rememger seeing reference check failures when building bootstrap files: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1464546176 . If you didn't already address it that would be another blocker.
