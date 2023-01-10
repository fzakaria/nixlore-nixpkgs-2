From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: 0.29.1 -> 0.29.7
Date: Tue, 10 Jan 2023 16:23:43 +0000
Message-ID: <209287.c1377521845@nixpkgs.nixlore.dev>
In-Reply-To: <209287@nixpkgs.nixlore.dev>
References: <209287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209287#issuecomment-1377521845
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-209287-to-release-22.11 origin/release-22.11
cd .worktree/backport-209287-to-release-22.11
git checkout -b backport-209287-to-release-22.11
ancref=$(git merge-base b1d001a53f8d756302a11a0b15e98e87119faf20 b88ca1e7162650afca8d8e6749b99de8b82cd9b9)
git cherry-pick -x $ancref..b88ca1e7162650afca8d8e6749b99de8b82cd9b9
```
