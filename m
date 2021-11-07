From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kernels 2021-11-06
Date: Sun, 07 Nov 2021 12:16:21 +0000
Message-ID: <144921.c962600209@nixpkgs.nixlore.dev>
In-Reply-To: <144921@nixpkgs.nixlore.dev>
References: <144921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144921#issuecomment-962600209
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-144921-to-release-21.05 origin/release-21.05
cd .worktree/backport-144921-to-release-21.05
git checkout -b backport-144921-to-release-21.05
ancref=$(git merge-base d3501f7427f7de4c2f44cd40078b8444de19a279 0be2bcf9288ce0648e03e0dd3ac196cd381b28b8)
git cherry-pick -x $ancref..0be2bcf9288ce0648e03e0dd3ac196cd381b28b8
```
