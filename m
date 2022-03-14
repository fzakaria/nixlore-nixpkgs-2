From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Mon, 14 Mar 2022 00:14:26 +0000
Message-ID: <148779.c1066215743@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-1066215743
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already failed to keep up with the package list some time ago. Think this issue has probably served its purpose and should be closed. Of course we still aim for the goal of removing Python 2 and all of its packages from `nixpkgs`, eventually. And of course you are still very welcome to submit pull requests that remove/update affected packages.

If anybody wants to pick this up again in the future (hello @ piegames from in half a year ^^), here's a few things that should be improved:

- Maybe break things down into smaller batches specialized on different topics (e.g. only Python 2 leaf packages, or the whole Gtk2 dependency subtree that depends on Python 2)
- Tracking of packages must be done as automatically as possible. This could be through a bullet point list, or through bulk generated issues – one per package – in a dedicated issue board.
- We need more people who help. (A lot of these packages are not that well maintained) The way that only a few persons do bulk removal PRs is not sustainable, doing these is really intense.
