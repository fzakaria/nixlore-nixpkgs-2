From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss_esr: 3.79.2 -> 3.79.3
Date: Wed, 11 Jan 2023 15:38:45 +0000
Message-ID: <210137.c1378974288@nixpkgs.nixlore.dev>
In-Reply-To: <210137@nixpkgs.nixlore.dev>
References: <210137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210137#issuecomment-1378974288
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-210137-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-210137-to-staging-22.11
git checkout -b backport-210137-to-staging-22.11
ancref=$(git merge-base d81bc4beae4fc72ef320285f2013262f76ac80dc 3a41f834f0c389d0c93caadb4336ed45a32f1ce9)
git cherry-pick -x $ancref..3a41f834f0c389d0c93caadb4336ed45a32f1ce9
```
