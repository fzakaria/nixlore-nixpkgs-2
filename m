From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode, vscodium: 1.62.3 -> 1.63.0
Date: Thu, 09 Dec 2021 14:09:53 +0000
Message-ID: <149829.c989886917@nixpkgs.nixlore.dev>
In-Reply-To: <149829@nixpkgs.nixlore.dev>
References: <149829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149829#issuecomment-989886917
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149829-to-release-21.05 origin/release-21.05
cd .worktree/backport-149829-to-release-21.05
git checkout -b backport-149829-to-release-21.05
ancref=$(git merge-base e3d3b001937ad45ad90ed32ae2e4642a7b335705 0265685614f0b06c0216aafe8a58eb333486a0d0)
git cherry-pick -x $ancref..0265685614f0b06c0216aafe8a58eb333486a0d0
```
