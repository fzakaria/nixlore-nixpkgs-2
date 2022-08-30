From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: add patch for CVE-2022-35920
Date: Tue, 30 Aug 2022 18:02:19 +0000
Message-ID: <185577.c1231991422@nixpkgs.nixlore.dev>
In-Reply-To: <185577@nixpkgs.nixlore.dev>
References: <185577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185577#issuecomment-1231991422
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185577-to-release-22.05 origin/release-22.05
cd .worktree/backport-185577-to-release-22.05
git checkout -b backport-185577-to-release-22.05
ancref=$(git merge-base 4bdf4169ad2896236895ca607a843f30c9680345 74ac0fc338cac2c3faa80bf65cea5c157e446abf)
git cherry-pick -x $ancref..74ac0fc338cac2c3faa80bf65cea5c157e446abf
```
