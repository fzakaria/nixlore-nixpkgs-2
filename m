From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coconut:_1.4.3_=E2=86=92_1.5.0?=
Date: Thu, 21 Oct 2021 04:50:18 +0000
Message-ID: <141783.c948255309@nixpkgs.nixlore.dev>
In-Reply-To: <141783@nixpkgs.nixlore.dev>
References: <141783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141783#issuecomment-948255309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141783-to-release-21.05 origin/release-21.05
cd .worktree/backport-141783-to-release-21.05
git checkout -b backport-141783-to-release-21.05
ancref=$(git merge-base 5f0194220f2402b06f7f79bba6351895facb5acb c61d6d45c9eb98c70e99f045f53f2705fe8ecd63)
git cherry-pick -x $ancref..c61d6d45c9eb98c70e99f045f53f2705fe8ecd63
```
