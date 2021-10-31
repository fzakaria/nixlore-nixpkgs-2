From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.38 -> 0.3.39
Date: Sun, 31 Oct 2021 14:40:49 +0000
Message-ID: <142865.c955712833@nixpkgs.nixlore.dev>
In-Reply-To: <142865@nixpkgs.nixlore.dev>
References: <142865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142865#issuecomment-955712833
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142865-to-release-21.05 origin/release-21.05
cd .worktree/backport-142865-to-release-21.05
git checkout -b backport-142865-to-release-21.05
ancref=$(git merge-base fc8b762f1b0a3fd686588fc8314e501b121e910a b3bcf51c05aa4a1929d623cf01722a271da74888)
git cherry-pick -x $ancref..b3bcf51c05aa4a1929d623cf01722a271da74888
```
