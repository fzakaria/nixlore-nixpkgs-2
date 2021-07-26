From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.0.5 -> 14.1.0
Date: Mon, 26 Jul 2021 13:41:39 +0000
Message-ID: <131017.c886714161@nixpkgs.nixlore.dev>
In-Reply-To: <131017@nixpkgs.nixlore.dev>
References: <131017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131017#issuecomment-886714161
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you're describing is _stale_, not _stable_. You're just locking in the bugs and issues that exist at a certain point, refusing to fix them. Stable should be usable in practice, not ignored. That might imply leaving many packages untouched, but GitLab should be kept up-to-date: firstly, the scenario you describe where no security issues arise in six months doesn't happen in practice and secondly, a slow trickle of updates is much easier to handle than jumping multiple versions all at once when the next version of NixOS comes around (if it's even possible to upgrade cleanly at that point).

As stated earlier, major breaking changes should not be backported.

If GitLab is not a leaf package in your setup, I'm not sure what you're doing, but it probably falls outside any usage we can reasonably account for.
