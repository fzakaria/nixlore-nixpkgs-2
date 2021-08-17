From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 4.0.2312.38-1 -> 4.1.2369.18-1
Date: Tue, 17 Aug 2021 16:11:35 +0000
Message-ID: <134425.c900433500@nixpkgs.nixlore.dev>
In-Reply-To: <134425@nixpkgs.nixlore.dev>
References: <134425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134425#issuecomment-900433500
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134425-to-release-21.05 origin/release-21.05
cd .worktree/backport-134425-to-release-21.05
git checkout -b backport-134425-to-release-21.05
ancref=$(git merge-base 26e1c41f93659fc9f12537e4c26112e09fcc9c48 d4c84fed3f14e475e3dca0442a0baa8390945c6b)
git cherry-pick -x $ancref..d4c84fed3f14e475e3dca0442a0baa8390945c6b
```
