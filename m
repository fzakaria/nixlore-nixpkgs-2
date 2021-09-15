From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.60.0 -> 1.60.1
Date: Wed, 15 Sep 2021 10:28:20 +0000
Message-ID: <137927.c919898035@nixpkgs.nixlore.dev>
In-Reply-To: <137927@nixpkgs.nixlore.dev>
References: <137927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137927#issuecomment-919898035
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137927-to-release-21.05 origin/release-21.05
cd .worktree/backport-137927-to-release-21.05
git checkout -b backport-137927-to-release-21.05
ancref=$(git merge-base bcd607489d76795508c48261e1ad05f5d4b7672f 268c8d77ca7302dd8c72370532e5158a0a3e4a2e)
git cherry-pick -x $ancref..268c8d77ca7302dd8c72370532e5158a0a3e4a2e
```
