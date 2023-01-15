From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: Fix ANSI Escape Sequence Injection vulns via DWARF
Date: Sun, 15 Jan 2023 22:41:42 +0000
Message-ID: <210981.c1383272630@nixpkgs.nixlore.dev>
In-Reply-To: <210981@nixpkgs.nixlore.dev>
References: <210981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210981#issuecomment-1383272630
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210981-to-release-22.11 origin/release-22.11
cd .worktree/backport-210981-to-release-22.11
git checkout -b backport-210981-to-release-22.11
ancref=$(git merge-base 7d3f7637c6a0ac08f953ed940449f6ca4cf4d5fb 5a61f34f2e731059b67daa59d0d398688a477cfb)
git cherry-pick -x $ancref..5a61f34f2e731059b67daa59d0d398688a477cfb
```
