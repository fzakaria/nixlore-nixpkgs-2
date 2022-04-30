From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Sat, 30 Apr 2022 03:25:42 +0000
Message-ID: <168113.c1113902680@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1113902680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this deserves a brief changelog entry (under “Backwards incompatible changes”)

Done.

I noticed that after your changes, there were only three uses of this predicate remaining.  How about we just inline its definition and remove the predicate entirely?  Since both renaming it and deleting it are both backwards-incompatible changes, I further suggest doing both at the same time so we only have one such change rather than two.

I've pushed an extra commit onto this PR which does what is described in the previous paragraph.  If that's not okay, you can merge all-but-the-last commit in this series.

Let me know if I should squash all or some of the commits.
