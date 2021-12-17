From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.7.2 -> 0.8.1
Date: Fri, 17 Dec 2021 07:09:18 +0000
Message-ID: <148425.c996488208@nixpkgs.nixlore.dev>
In-Reply-To: <148425@nixpkgs.nixlore.dev>
References: <148425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148425#issuecomment-996488208
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-148425-to-release-21.05 origin/release-21.05
cd .worktree/backport-148425-to-release-21.05
git checkout -b backport-148425-to-release-21.05
ancref=$(git merge-base 2db21cf063d49cf7c1265959c1799c8cc64da538 482a9f3776abb936d5bdd4bc7fb5668ce902af05)
git cherry-pick -x $ancref..482a9f3776abb936d5bdd4bc7fb5668ce902af05
```
