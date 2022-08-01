From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.2.2 -> 1.2.3
Date: Mon, 01 Aug 2022 11:26:02 +0000
Message-ID: <184343.c1201073311@nixpkgs.nixlore.dev>
In-Reply-To: <184343@nixpkgs.nixlore.dev>
References: <184343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184343#issuecomment-1201073311
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-184343-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-184343-to-staging-22.05
git checkout -b backport-184343-to-staging-22.05
ancref=$(git merge-base b8dff84931b4192eb93c10c6bc06752e9c93f88e 964ee6f55f23058eead4bbfd3c3c037213a251f0)
git cherry-pick -x $ancref..964ee6f55f23058eead4bbfd3c3c037213a251f0
```
