From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74: 7.4.21 -> 7.4.23
Date: Mon, 13 Sep 2021 08:47:41 +0000
Message-ID: <137616.c917974807@nixpkgs.nixlore.dev>
In-Reply-To: <137616@nixpkgs.nixlore.dev>
References: <137616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137616#issuecomment-917974807
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137616-to-release-21.05 origin/release-21.05
cd .worktree/backport-137616-to-release-21.05
git checkout -b backport-137616-to-release-21.05
ancref=$(git merge-base 3a7e5f6c25155e09f7fe4b9ccb13dde339007377 3fbb55710d31b27c8fa5897e4e7714ea54ce06e5)
git cherry-pick -x $ancref..3fbb55710d31b27c8fa5897e4e7714ea54ce06e5
```
