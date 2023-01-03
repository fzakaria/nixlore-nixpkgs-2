From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moolticute: 0.55.0 -> 1.01.0. hughobrien as maintainer.
Date: Tue, 03 Jan 2023 05:06:42 +0000
Message-ID: <206185.c1369399833@nixpkgs.nixlore.dev>
In-Reply-To: <206185@nixpkgs.nixlore.dev>
References: <206185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206185#issuecomment-1369399833
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, you can use `git rebase -i HEAD~3` to reword those commits; change the command next to the two commits in this PR to `reword`. Your `$EDITOR` will open up so you can edit each message. After you're done, you'll need to do `git push -f` to update the branch.

Edit: In future PRs, if you make a different amount of commits, change `HEAD~3` to `HEAD~(number of commits + 1)`.
