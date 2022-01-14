From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.42.2 -> 3.42.3
Date: Fri, 14 Jan 2022 21:15:11 +0000
Message-ID: <154185.c1013478113@nixpkgs.nixlore.dev>
In-Reply-To: <154185@nixpkgs.nixlore.dev>
References: <154185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154185#issuecomment-1013478113
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-154185-to-release-21.11 origin/release-21.11
cd .worktree/backport-154185-to-release-21.11
git checkout -b backport-154185-to-release-21.11
ancref=$(git merge-base 8928525bd8b8cdc1235a92a89b72cbbe5bd8a00d aba6be0888dcb5e7d725be0827725fa1b20691ee)
git cherry-pick -x $ancref..aba6be0888dcb5e7d725be0827725fa1b20691ee
```
