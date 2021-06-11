From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Kernels 2021-06-10
Date: Fri, 11 Jun 2021 19:27:43 +0000
Message-ID: <126540.c859793904@nixpkgs.nixlore.dev>
In-Reply-To: <126540@nixpkgs.nixlore.dev>
References: <126540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126540#issuecomment-859793904
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-126540-to-release-21.05 origin/release-21.05
cd .worktree/backport-126540-to-release-21.05
git checkout -b backport-126540-to-release-21.05
ancref=$(git merge-base 6c32f4e17229ba9b1726c003262b7eac05baed98 c22128ed44db5b8c2fa0c66ed8a33e1660421739)
git cherry-pick -x $ancref..c22128ed44db5b8c2fa0c66ed8a33e1660421739
```
