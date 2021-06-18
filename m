From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: 5.4.0 -> 5.4.2
Date: Fri, 18 Jun 2021 15:14:55 +0000
Message-ID: <127340.c864110306@nixpkgs.nixlore.dev>
In-Reply-To: <127340@nixpkgs.nixlore.dev>
References: <127340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127340#issuecomment-864110306
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-127340-to-release-20.09 origin/release-20.09
cd .worktree/backport-127340-to-release-20.09
git checkout -b backport-127340-to-release-20.09
ancref=$(git merge-base ff17ccefee433f8899aca0e6f5b310877483c33a 8c6c14f7a6fd81f1c6b66514aca8718ede68ee1a)
git cherry-pick -x $ancref..8c6c14f7a6fd81f1c6b66514aca8718ede68ee1a
```
