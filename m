From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.19 -> 0.0.20
Date: Thu, 15 Sep 2022 21:32:57 +0000
Message-ID: <191383.c1248654900@nixpkgs.nixlore.dev>
In-Reply-To: <191383@nixpkgs.nixlore.dev>
References: <191383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191383#issuecomment-1248654900
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-191383-to-release-22.05 origin/release-22.05
cd .worktree/backport-191383-to-release-22.05
git checkout -b backport-191383-to-release-22.05
ancref=$(git merge-base 3b104056ffa3264b71b06f32b9bfe95cc5474dee 3fcf17c3484955b73d2e92efd3ab0da3176e02b1)
git cherry-pick -x $ancref..3fcf17c3484955b73d2e92efd3ab0da3176e02b1
```
