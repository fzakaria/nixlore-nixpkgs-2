From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Tue, 08 Dec 2020 23:49:44 +0000
Message-ID: <105846.c741256157@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-741256157
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is not what we want because the could lead to immediate failures after merging. Otherwise we would need to rebase PRs before merging. Please do not run nixpkgs-review with your modified NIX_PATH or otherwise I can't really trust it.

@SuperSandro2000 There's certainly merit on trying to build on current `master`, but that's not reproducible, and I think it's useful to first test the PR itself to exclude that something new in `master` is the actual failure reason. It's not possible to guarantee clean builds with nixpkgs-review especially for large builds, as nixpkgs advances faster than we can build stuff (e.g. every 10 minutes currently; the more recent, the less likely the breakage is of course).

> Not really. This is nixpkgs-review on darwin which only build a 10th of the rebuilds on linux.

Ah sorry, I had not spotted the platform in your comment.
