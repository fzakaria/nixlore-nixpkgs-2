From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: Fix possible NULL dereference
Date: Sat, 11 Jun 2022 00:20:42 +0000
Message-ID: <177120.c1152813126@nixpkgs.nixlore.dev>
In-Reply-To: <177120@nixpkgs.nixlore.dev>
References: <177120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177120#issuecomment-1152813126
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-177120-to-release-21.11 origin/release-21.11
cd .worktree/backport-177120-to-release-21.11
git checkout -b backport-177120-to-release-21.11
ancref=$(git merge-base a58de450c514aa1bc5a4999f92656ab6b600dc59 eb900ded42e95632bcc06f3b19238c9222c2ba8c)
git cherry-pick -x $ancref..eb900ded42e95632bcc06f3b19238c9222c2ba8c
```
