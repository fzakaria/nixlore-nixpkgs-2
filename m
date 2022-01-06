From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.5.8 -> 1.5.9
Date: Thu, 06 Jan 2022 16:14:48 +0000
Message-ID: <153733.c1006715680@nixpkgs.nixlore.dev>
In-Reply-To: <153733@nixpkgs.nixlore.dev>
References: <153733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153733#issuecomment-1006715680
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153733-to-release-21.11 origin/release-21.11
cd .worktree/backport-153733-to-release-21.11
git checkout -b backport-153733-to-release-21.11
ancref=$(git merge-base e4f818576620732ec564d21e88e96b579d9a0782 8553a5d3dc2aa6bb10f4b0c67a51fe34ad03c49e)
git cherry-pick -x $ancref..8553a5d3dc2aa6bb10f4b0c67a51fe34ad03c49e
```
