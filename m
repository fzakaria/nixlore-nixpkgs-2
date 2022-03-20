From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 474 -> 477
Date: Sun, 20 Mar 2022 18:49:04 +0000
Message-ID: <163210.c1073309822@nixpkgs.nixlore.dev>
In-Reply-To: <163210@nixpkgs.nixlore.dev>
References: <163210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163210#issuecomment-1073309822
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-163210-to-release-21.11 origin/release-21.11
cd .worktree/backport-163210-to-release-21.11
git checkout -b backport-163210-to-release-21.11
ancref=$(git merge-base 6b5006b249f007141692a3f294b01b13414c7516 d216b6ab039217d8538f1ebd32b1272c1f00b5f0)
git cherry-pick -x $ancref..d216b6ab039217d8538f1ebd32b1272c1f00b5f0
```
