From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.3 -> 2.4.5
Date: Wed, 14 Jun 2023 12:31:54 +0000
Message-ID: <236626.c1591103976@nixpkgs.nixlore.dev>
In-Reply-To: <236626@nixpkgs.nixlore.dev>
References: <236626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236626#issuecomment-1591103976
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-236626-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-236626-to-staging-23.05
git checkout -b backport-236626-to-staging-23.05
ancref=$(git merge-base 98ca6d6baf7e4796d76422a2b48cd543deb29bfd 1ff6509383f4c74976b1d78702a1c8190aa5669a)
git cherry-pick -x $ancref..1ff6509383f4c74976b1d78702a1c8190aa5669a
```
