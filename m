From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: add patch for CVE-2021-3468
Date: Mon, 10 Oct 2022 14:55:48 +0000
Message-ID: <195331.c1273441986@nixpkgs.nixlore.dev>
In-Reply-To: <195331@nixpkgs.nixlore.dev>
References: <195331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195331#issuecomment-1273441986
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-195331-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-195331-to-staging-22.05
git checkout -b backport-195331-to-staging-22.05
ancref=$(git merge-base 579766d1fda7fc2a52db4ed822f08bdbf3440cb5 039e1a05f5db32f5e9ff9dfe13501d631b7001bf)
git cherry-pick -x $ancref..039e1a05f5db32f5e9ff9dfe13501d631b7001bf
```
