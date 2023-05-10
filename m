From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_*, except testing, 4.14: apply patch for CVE-2023-32233
Date: Wed, 10 May 2023 11:17:03 +0000
Message-ID: <230947.c1541985440@nixpkgs.nixlore.dev>
In-Reply-To: <230947@nixpkgs.nixlore.dev>
References: <230947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230947#issuecomment-1541985440
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-230947-to-release-22.11 origin/release-22.11
cd .worktree/backport-230947-to-release-22.11
git checkout -b backport-230947-to-release-22.11
ancref=$(git merge-base f56995c6eea5777baf30c141a847e2f5d3b7c130 99e65bb00d18003476148d8c153e2b8721b8c335)
git cherry-pick -x $ancref..99e65bb00d18003476148d8c153e2b8721b8c335
```
