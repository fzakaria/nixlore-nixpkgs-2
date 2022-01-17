From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-12-27T07-23-18Z -> 2022-01-08T03-11-54Z
Date: Mon, 17 Jan 2022 12:33:34 +0000
Message-ID: <154640.c1014472989@nixpkgs.nixlore.dev>
In-Reply-To: <154640@nixpkgs.nixlore.dev>
References: <154640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154640#issuecomment-1014472989
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-154640-to-release-21.11 origin/release-21.11
cd .worktree/backport-154640-to-release-21.11
git checkout -b backport-154640-to-release-21.11
ancref=$(git merge-base 7c50aeaf11379df18f918e965f75266414d0da9b c45c58d7dc67f65ab607604907ae79bc41a782ad)
git cherry-pick -x $ancref..c45c58d7dc67f65ab607604907ae79bc41a782ad
```
