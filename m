From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.03] Backport of nixpart0 fixes against glibc >= 2.28
Date: Sun, 14 Jun 2020 10:25:28 +0000
Message-ID: <90064.c643747297@nixpkgs.nixlore.dev>
In-Reply-To: <90064@nixpkgs.nixlore.dev>
References: <90064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90064#issuecomment-643747297
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I checked, cherry-picking merge commits had a somewhat bad UX.

Currently observed practice in nixpkgs seems to be `git cherry-pick -x` of the individual commits of the original PR, which seems to be much easier, while retaining pointers to the original PR (commits).

This PR currently doesn't have any reference to the old commits. I'd suggest to `git cherry-pick -x` the individual commits again, to be consistent with how it's mostly done.
