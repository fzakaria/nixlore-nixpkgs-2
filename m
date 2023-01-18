From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddev: init at 1.21.4
Date: Wed, 18 Jan 2023 20:11:25 +0000
Message-ID: <210579.c1387714364@nixpkgs.nixlore.dev>
In-Reply-To: <210579@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579#issuecomment-1387714364
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you squash your commits into 2 commits:
> 
> @JulienMalka I commingled the new author and initial ddev project in my first commit. Should I roll it all back and submit more cleanly?

You probably want to do something like ``git reset HEAD~4``, then commit again in the right order and by splitting the commits like explained, then push again using ``git push --force``
