From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 94.0 -> 94.0.1
Date: Fri, 19 Nov 2021 13:23:30 +0000
Message-ID: <145005.c974069480@nixpkgs.nixlore.dev>
In-Reply-To: <145005@nixpkgs.nixlore.dev>
References: <145005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145005#issuecomment-974069480
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-145005-to-release-21.05 origin/release-21.05
cd .worktree/backport-145005-to-release-21.05
git checkout -b backport-145005-to-release-21.05
ancref=$(git merge-base ccd6afddbe1c903fab546b5ae35e135dcc33b48e 8f499b97ad9c9d7fad6423fa4d334db11a860494)
git cherry-pick -x $ancref..8f499b97ad9c9d7fad6423fa4d334db11a860494
```
