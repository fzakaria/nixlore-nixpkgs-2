From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.github.copilot: 1.46.6822 -> 1.56.7152
Date: Fri, 04 Nov 2022 16:15:15 +0000
Message-ID: <198299.c1303824168@nixpkgs.nixlore.dev>
In-Reply-To: <198299@nixpkgs.nixlore.dev>
References: <198299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198299#issuecomment-1303824168
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-198299-to-release-22.05 origin/release-22.05
cd .worktree/backport-198299-to-release-22.05
git checkout -b backport-198299-to-release-22.05
ancref=$(git merge-base 4fce8949409b4eb6250edf612cf30ab9a94c0da6 c988052ad56d9bc179e3bd05f5c5a24b8777b83a)
git cherry-pick -x $ancref..c988052ad56d9bc179e3bd05f5c5a24b8777b83a
```
