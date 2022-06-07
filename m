From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfuse: Re-lock dependencies
Date: Tue, 07 Jun 2022 20:34:57 +0000
Message-ID: <176315.c1149140327@nixpkgs.nixlore.dev>
In-Reply-To: <176315@nixpkgs.nixlore.dev>
References: <176315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176315#issuecomment-1149140327
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-176315-to-release-21.11 origin/release-21.11
cd .worktree/backport-176315-to-release-21.11
git checkout -b backport-176315-to-release-21.11
ancref=$(git merge-base b113c0a9b4259391a4c5304aefe2ae076d16e3b5 4537ba53c00ce2bc072f5c2981f737ed254757be)
git cherry-pick -x $ancref..4537ba53c00ce2bc072f5c2981f737ed254757be
```
