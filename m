From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 5.37.2 -> 5.37.5
Date: Fri, 17 Dec 2021 12:35:35 +0000
Message-ID: <150750.c996689647@nixpkgs.nixlore.dev>
In-Reply-To: <150750@nixpkgs.nixlore.dev>
References: <150750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150750#issuecomment-996689647
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-150750-to-release-21.05 origin/release-21.05
cd .worktree/backport-150750-to-release-21.05
git checkout -b backport-150750-to-release-21.05
ancref=$(git merge-base dc6a5c46c0d04635938599d11dfa50c4cfd9379e 2c1902f6aa4013338f9753772e96cd40870952be)
git cherry-pick -x $ancref..2c1902f6aa4013338f9753772e96cd40870952be
```
