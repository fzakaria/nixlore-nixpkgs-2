From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: 23.3.4.4 -> 23.3.4.5
Date: Sun, 25 Jul 2021 11:24:21 +0000
Message-ID: <131418.c886187276@nixpkgs.nixlore.dev>
In-Reply-To: <131418@nixpkgs.nixlore.dev>
References: <131418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131418#issuecomment-886187276
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131418-to-release-21.05 origin/release-21.05
cd .worktree/backport-131418-to-release-21.05
git checkout -b backport-131418-to-release-21.05
ancref=$(git merge-base 1730d167ec5a997554da787e40f49d4d05ca699a 53d45d04f5ba0e58bd6cc5dac23cb79f02d7a328)
git cherry-pick -x $ancref..53d45d04f5ba0e58bd6cc5dac23cb79f02d7a328
```
