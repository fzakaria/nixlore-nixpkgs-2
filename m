From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imlib: drop
Date: Thu, 05 Jan 2023 17:12:39 +0000
Message-ID: <208995.c1372495755@nixpkgs.nixlore.dev>
In-Reply-To: <208995@nixpkgs.nixlore.dev>
References: <208995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208995#issuecomment-1372495755
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208995-to-release-22.11 origin/release-22.11
cd .worktree/backport-208995-to-release-22.11
git checkout -b backport-208995-to-release-22.11
ancref=$(git merge-base aa371581dd110352b217e214867dd2a83660fa3c 113b3cb395d711ba746b15afe0907842dd7e5dd9)
git cherry-pick -x $ancref..113b3cb395d711ba746b15afe0907842dd7e5dd9
```
