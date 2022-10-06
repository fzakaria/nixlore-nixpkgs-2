From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jakebecker.elixir-ls: alias
Date: Thu, 06 Oct 2022 15:25:17 +0000
Message-ID: <194742.c1270264652@nixpkgs.nixlore.dev>
In-Reply-To: <194742@nixpkgs.nixlore.dev>
References: <194742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194742#issuecomment-1270264652
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194742-to-release-22.05 origin/release-22.05
cd .worktree/backport-194742-to-release-22.05
git checkout -b backport-194742-to-release-22.05
ancref=$(git merge-base c98c903229df94149b73b3bb10b9e54806245028 57df985d4f28fcc1109d5cd9b2612c1753bab8dd)
git cherry-pick -x $ancref..57df985d4f28fcc1109d5cd9b2612c1753bab8dd
```
