From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vscode-extensions: update extensions maintained by me
Date: Sun, 29 May 2022 21:42:51 +0000
Message-ID: <175345.c1140529935@nixpkgs.nixlore.dev>
In-Reply-To: <175345@nixpkgs.nixlore.dev>
References: <175345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175345#issuecomment-1140529935
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-175345-to-release-22.05 origin/release-22.05
cd .worktree/backport-175345-to-release-22.05
git checkout -b backport-175345-to-release-22.05
ancref=$(git merge-base 8671f6a86559bd47501209e65fa893baf5db6039 e83a7e33ca52a86914bff7076e57fb5aecbb8717)
git cherry-pick -x $ancref..e83a7e33ca52a86914bff7076e57fb5aecbb8717
```
