From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 19:16:35 +0000
Message-ID: <201859.c1328320418@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328320418
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 22.11 hasn't even been released yet and the effect in terms of disabled packages is very small (from running `./maintainers/scripts/rebuild-amount.sh` to compare this PR to `master`):

Backporting this right now to 22.11 will leave almost no time to fix the packages that it will break before the release.

I use at least two packages that will be affected by this change (`sx` and `mons` thanks to their usage of `resholve`).
