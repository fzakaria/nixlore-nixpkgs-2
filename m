From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2022d -> 2022e
Date: Thu, 13 Oct 2022 17:23:20 +0000
Message-ID: <195586.c1277942530@nixpkgs.nixlore.dev>
In-Reply-To: <195586@nixpkgs.nixlore.dev>
References: <195586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195586#issuecomment-1277942530
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-195586-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-195586-to-staging-22.05
git checkout -b backport-195586-to-staging-22.05
ancref=$(git merge-base c3ddd95cf24639a6115c7756d78d9946e609e554 8a2b098a1b94ed55efd4e627919da7aa89d0af49)
git cherry-pick -x $ancref..8a2b098a1b94ed55efd4e627919da7aa89d0af49
```
