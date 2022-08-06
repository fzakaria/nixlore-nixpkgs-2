From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patch for CVE-2022-34526
Date: Sat, 06 Aug 2022 06:34:59 +0000
Message-ID: <184317.c1207160090@nixpkgs.nixlore.dev>
In-Reply-To: <184317@nixpkgs.nixlore.dev>
References: <184317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184317#issuecomment-1207160090
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-184317-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-184317-to-staging-22.05
git checkout -b backport-184317-to-staging-22.05
ancref=$(git merge-base b8dff84931b4192eb93c10c6bc06752e9c93f88e 6601a13a79ccebdac8eff38273c0792b92a833c9)
git cherry-pick -x $ancref..6601a13a79ccebdac8eff38273c0792b92a833c9
```
