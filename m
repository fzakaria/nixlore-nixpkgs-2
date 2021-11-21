From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add kernel.org mirrors where appropriate
Date: Sun, 21 Nov 2021 13:56:38 +0000
Message-ID: <145803.c974822309@nixpkgs.nixlore.dev>
In-Reply-To: <145803@nixpkgs.nixlore.dev>
References: <145803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145803#issuecomment-974822309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-145803-to-release-21.05 origin/release-21.05
cd .worktree/backport-145803-to-release-21.05
git checkout -b backport-145803-to-release-21.05
ancref=$(git merge-base fd9cbb1bed26fa9687c8ca0d7d57f586ee355d63 720caae4adbe8086829f949cbc4c18da6b2a1c0f)
git cherry-pick -x $ancref..720caae4adbe8086829f949cbc4c18da6b2a1c0f
```
