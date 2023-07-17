From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_rt_5_4: fix build
Date: Mon, 17 Jul 2023 20:03:55 +0000
Message-ID: <244006.c1638791876@nixpkgs.nixlore.dev>
In-Reply-To: <244006@nixpkgs.nixlore.dev>
References: <244006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244006#issuecomment-1638791876
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244006-to-release-23.05 origin/release-23.05
cd .worktree/backport-244006-to-release-23.05
git checkout -b backport-244006-to-release-23.05
ancref=$(git merge-base 139259a37711f4a38371ef47c391535ea8d00e90 456c0392a0ebbf16b4cca1f63570c47d87de6ccf)
git cherry-pick -x $ancref..456c0392a0ebbf16b4cca1f63570c47d87de6ccf
```
