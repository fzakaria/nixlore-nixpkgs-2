From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pflask: 2015-12-17 -> 2018-01-23
Date: Sat, 19 Mar 2022 17:52:09 +0000
Message-ID: <164601.c1073052916@nixpkgs.nixlore.dev>
In-Reply-To: <164601@nixpkgs.nixlore.dev>
References: <164601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164601#issuecomment-1073052916
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you amend the commit with no changes and force-push, eval should work.

The logs say `This SHA and context has reached the maximum number of statuses.`, so some GitHub API weirdness probably caused ofborg to set too many statuses. The only way to "reset" that counter is to create a brand new commit and push it (`git commit --amend --no-edit && git push --force-with-lease` should do it).
