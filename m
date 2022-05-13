From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2022-03-22T02-05-10Z -> 2022-05-08T23-50-31Z
Date: Fri, 13 May 2022 19:36:18 +0000
Message-ID: <172605.c1126383537@nixpkgs.nixlore.dev>
In-Reply-To: <172605@nixpkgs.nixlore.dev>
References: <172605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172605#issuecomment-1126383537
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172605-to-release-21.11 origin/release-21.11
cd .worktree/backport-172605-to-release-21.11
git checkout -b backport-172605-to-release-21.11
ancref=$(git merge-base 914f090a03c2ff7ceb35b8a600815edb8e829f5d eedc6b083e460f53c68cd4648ce834aeca39b994)
git cherry-pick -x $ancref..eedc6b083e460f53c68cd4648ce834aeca39b994
```
