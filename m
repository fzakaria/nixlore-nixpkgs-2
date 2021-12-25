From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matplotlib-inline: Don't depend on matplotlib -> smaller ipython closure
Date: Sat, 25 Dec 2021 21:52:23 +0000
Message-ID: <151253.c1001075425@nixpkgs.nixlore.dev>
In-Reply-To: <151253@nixpkgs.nixlore.dev>
References: <151253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151253#issuecomment-1001075425
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, it's much better. I also wondered about putting the release notes change in the same commit as the change itself, is there a preference for that?

That's another option, I think that's left up to author preference. The two are highly coupled.

I would do a separate commit just because the potential of merge conflicts, you're not likely to have one in the mathplotlib expression, but likely to get one with release notes.
