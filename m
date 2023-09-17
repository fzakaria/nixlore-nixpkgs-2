From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-sensible: patch vimrc detection
Date: Sun, 17 Sep 2023 00:19:50 +0000
Message-ID: <255520.c1722349946@nixpkgs.nixlore.dev>
In-Reply-To: <255520@nixpkgs.nixlore.dev>
References: <255520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255520#issuecomment-1722349946
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255520-to-release-23.05 origin/release-23.05
cd .worktree/backport-255520-to-release-23.05
git checkout -b backport-255520-to-release-23.05
ancref=$(git merge-base 982a9bcc79d338e3cd177c9d109dbac5b5569750 9a98cd21e8c8c920830acfa55c5acdc82ea1b7a6)
git cherry-pick -x $ancref..9a98cd21e8c8c920830acfa55c5acdc82ea1b7a6
```
