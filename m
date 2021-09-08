From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-09-07
Date: Wed, 08 Sep 2021 10:15:36 +0000
Message-ID: <137026.c915108320@nixpkgs.nixlore.dev>
In-Reply-To: <137026@nixpkgs.nixlore.dev>
References: <137026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137026#issuecomment-915108320
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137026-to-release-21.05 origin/release-21.05
cd .worktree/backport-137026-to-release-21.05
git checkout -b backport-137026-to-release-21.05
ancref=$(git merge-base 10ce023e3d9c49111a05acb42930535b9d43097d 5506944f72fa9750a3139c5b2cc415ab034baf7d)
git cherry-pick -x $ancref..5506944f72fa9750a3139c5b2cc415ab034baf7d
```
