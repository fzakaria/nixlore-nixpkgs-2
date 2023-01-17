From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport 210848] tagparser: 11.5.0 -> 11.5.1
Date: Tue, 17 Jan 2023 00:03:55 +0000
Message-ID: <210849.c1384684050@nixpkgs.nixlore.dev>
In-Reply-To: <210849@nixpkgs.nixlore.dev>
References: <210849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210849#issuecomment-1384684050
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's perfectly valid for the committer to do a rebase-merge, in which case you don't know the final commit hash until that button is hit. It's not a matter of who's "responsible" for it, it's more that it has a habit of happening when we have parallel PRs, and we'd rather it didn't. We also try to avoid parallel PRs because it can lead to it being merged to the stable branch before master, another thing we don't want.
