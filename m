From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 101.0.4951.64 -> 102.0.5005.61
Date: Thu, 26 May 2022 18:24:55 +0000
Message-ID: <174338.c1138883057@nixpkgs.nixlore.dev>
In-Reply-To: <174338@nixpkgs.nixlore.dev>
References: <174338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174338#issuecomment-1138883057
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-174338-to-release-22.05 origin/release-22.05
cd .worktree/backport-174338-to-release-22.05
git checkout -b backport-174338-to-release-22.05
ancref=$(git merge-base 824ad4fe309cfdadcb8614c0cfb2f1784325f615 e48814a245e08d8af5441d27a78b63701c1ba7ec)
git cherry-pick -x $ancref..e48814a245e08d8af5441d27a78b63701c1ba7ec
```
