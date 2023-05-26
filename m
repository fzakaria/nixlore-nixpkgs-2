From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.elixir-lsp.vscode-elixir-ls: 0.13.0 -> 0.14.5
Date: Fri, 26 May 2023 08:33:19 +0000
Message-ID: <229744.c1564014344@nixpkgs.nixlore.dev>
In-Reply-To: <229744@nixpkgs.nixlore.dev>
References: <229744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229744#issuecomment-1564014344
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-229744-to-release-22.11 origin/release-22.11
cd .worktree/backport-229744-to-release-22.11
git checkout -b backport-229744-to-release-22.11
ancref=$(git merge-base fe591def0ff61eb4fbe0cda139b6f0b807f1a982 1597d6463e00f76f6327ae0354b5079f2a4cd3fe)
git cherry-pick -x $ancref..1597d6463e00f76f6327ae0354b5079f2a4cd3fe
```
