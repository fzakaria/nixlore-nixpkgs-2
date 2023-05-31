From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.elixir-lsp.vscode-elixir-ls: 0.14.5 -> 0.14.7
Date: Wed, 31 May 2023 08:23:51 +0000
Message-ID: <230618.c1569724686@nixpkgs.nixlore.dev>
In-Reply-To: <230618@nixpkgs.nixlore.dev>
References: <230618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230618#issuecomment-1569724686
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-230618-to-release-23.05 origin/release-23.05
cd .worktree/backport-230618-to-release-23.05
git checkout -b backport-230618-to-release-23.05
ancref=$(git merge-base 36ed883c9e9f979d578ecd52af5f341f35006cce ae6b1df643c932a6a714f2938148baf570739826)
git cherry-pick -x $ancref..ae6b1df643c932a6a714f2938148baf570739826
```
