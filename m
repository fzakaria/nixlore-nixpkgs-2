From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Kernels 2021-12-08
Date: Sun, 12 Dec 2021 22:38:10 +0000
Message-ID: <149620.c991984120@nixpkgs.nixlore.dev>
In-Reply-To: <149620@nixpkgs.nixlore.dev>
References: <149620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149620#issuecomment-991984120
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-149620-to-release-21.11 origin/release-21.11
cd .worktree/backport-149620-to-release-21.11
git checkout -b backport-149620-to-release-21.11
ancref=$(git merge-base 24e5300d4e901eec489d2b3e06276c17324c5217 dc7d9307aeeb3a295a0c2000f8524f2a8ec44827)
git cherry-pick -x $ancref..dc7d9307aeeb3a295a0c2000f8524f2a8ec44827
```
