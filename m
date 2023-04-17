From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_15: fix build!=(host==target) cross compilation
Date: Mon, 17 Apr 2023 06:47:20 +0000
Message-ID: <226551.c1510793666@nixpkgs.nixlore.dev>
In-Reply-To: <226551@nixpkgs.nixlore.dev>
References: <226551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226551#issuecomment-1510793666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good; I left some notes with minor nits.

I believe I've taken care of them; if not let me know.
 
> Could you also apply these changes to `llvmPackages_git`?

Done: b789673fb9d62d1fe86d9ea49dc492ff24c65256

Next force-push will be a squash.

> I definitely dropped the ball on making sure we didn't break cross in #194634.

Not at all!  We have almost no ofborg/hydra coverage for `pkgsCross` -- until we do I just sort of accept that things will break a lot.  Fortunately I am very, very close to having my daily-driver laptop be completely cross-compiled (by a much faster machine), so any future breakage should be noticed quickly.
