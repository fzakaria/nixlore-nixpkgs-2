From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3003.2 -> 3003.3
Date: Fri, 03 Sep 2021 19:05:08 +0000
Message-ID: <136619.c912749442@nixpkgs.nixlore.dev>
In-Reply-To: <136619@nixpkgs.nixlore.dev>
References: <136619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136619#issuecomment-912749442
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136619-to-release-21.05 origin/release-21.05
cd .worktree/backport-136619-to-release-21.05
git checkout -b backport-136619-to-release-21.05
ancref=$(git merge-base aa08f65df011f6bfee560d9a120982a52b779abb 4ad4ae68c427ef8458be34051b4e545eb752811c)
git cherry-pick -x $ancref..4ad4ae68c427ef8458be34051b4e545eb752811c
```
