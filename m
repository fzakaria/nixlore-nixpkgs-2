From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport release-23.05] Add packages
Date: Sat, 03 Jun 2023 01:08:25 +0000
Message-ID: <235645.c1574518695@nixpkgs.nixlore.dev>
In-Reply-To: <235645@nixpkgs.nixlore.dev>
References: <235645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235645#issuecomment-1574518695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to clean fork.

You can use `git rebase --interactive origin/master` to replay the commits on top of master from the remote repo and then reorder them or edit them.
You can also use `git checkout -p HEAD^` to selectively revert parts of previous commit and stage those changes. Then you can use `git commit --amend` to merge those changes into the previous commit.

Or just use `git reset fcc56872ca9c775018b6189face33c06e4936cff` to undo the commits and then selectively stage just the lines you want with `git add -p` to recreate the commits.
