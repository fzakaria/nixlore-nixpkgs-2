From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.11.3 -> 1.11.4
Date: Wed, 31 Aug 2022 19:37:25 +0000
Message-ID: <189150.c1233344500@nixpkgs.nixlore.dev>
In-Reply-To: <189150@nixpkgs.nixlore.dev>
References: <189150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189150#issuecomment-1233344500
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189150-to-release-22.05 origin/release-22.05
cd .worktree/backport-189150-to-release-22.05
git checkout -b backport-189150-to-release-22.05
ancref=$(git merge-base 1e0e95e88ed48e05dc9c0e898e84c87cc4c50368 8c68069328de82e719f3c8f94e7745570664e3e1)
git cherry-pick -x $ancref..8c68069328de82e719f3c8f94e7745570664e3e1
```
