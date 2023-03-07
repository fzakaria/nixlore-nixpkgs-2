From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.108.12 -> 3.110.0
Date: Tue, 07 Mar 2023 13:21:47 +0000
Message-ID: <219489.c1458163231@nixpkgs.nixlore.dev>
In-Reply-To: <219489@nixpkgs.nixlore.dev>
References: <219489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219489#issuecomment-1458163231
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-219489-to-release-22.11 origin/release-22.11
cd .worktree/backport-219489-to-release-22.11
git checkout -b backport-219489-to-release-22.11
ancref=$(git merge-base df4084e1dd48960102e0d60f64887aa997eabc79 f1911fd866d2ed05051c3b5cc20b459491f56d29)
git cherry-pick -x $ancref..f1911fd866d2ed05051c3b5cc20b459491f56d29
```
