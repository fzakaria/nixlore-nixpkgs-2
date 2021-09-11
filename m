From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: fix merged items in 20.09 rel notes
Date: Sat, 11 Sep 2021 11:03:22 +0000
Message-ID: <137363.c917387379@nixpkgs.nixlore.dev>
In-Reply-To: <137363@nixpkgs.nixlore.dev>
References: <137363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137363#issuecomment-917387379
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137363-to-release-21.05 origin/release-21.05
cd .worktree/backport-137363-to-release-21.05
git checkout -b backport-137363-to-release-21.05
ancref=$(git merge-base 3927df8f84ca7463781f65b15521048f57c978bb 2f9ec5838eb8f1fcfbb5808a482b08b403bfbbdd)
git cherry-pick -x $ancref..2f9ec5838eb8f1fcfbb5808a482b08b403bfbbdd
```
