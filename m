From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80: 8.0.8 -> 8.0.10
Date: Mon, 13 Sep 2021 14:01:17 +0000
Message-ID: <137627.c918222267@nixpkgs.nixlore.dev>
In-Reply-To: <137627@nixpkgs.nixlore.dev>
References: <137627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137627#issuecomment-918222267
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137627-to-release-21.05 origin/release-21.05
cd .worktree/backport-137627-to-release-21.05
git checkout -b backport-137627-to-release-21.05
ancref=$(git merge-base 14d784c45d732d214a7ed6f4bed54d8542f9d07b ab8017a2dd84af08ebfb4b9e43964013b3351f65)
git cherry-pick -x $ancref..ab8017a2dd84af08ebfb4b9e43964013b3351f65
```
