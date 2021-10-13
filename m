From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.faker: 8.8.2 -> 9.3.1
Date: Wed, 13 Oct 2021 03:37:36 +0000
Message-ID: <141436.c941887480@nixpkgs.nixlore.dev>
In-Reply-To: <141436@nixpkgs.nixlore.dev>
References: <141436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141436#issuecomment-941887480
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These extra commits are from master, looks like you based your PR on the very tip of master. Since these commits haven't been auto-merged into staging yet they show up here when you change the base branch.

The solution is to rebase /just your/ commits onto `$(git merge-base upstream/master upstream/staging)` and then force push before changing the base branch
