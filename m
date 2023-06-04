From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Sun, 04 Jun 2023 22:55:29 +0000
Message-ID: <231548.c1575763093@nixpkgs.nixlore.dev>
In-Reply-To: <231548@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#issuecomment-1575763093
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-231548-to-release-23.05 origin/release-23.05
cd .worktree/backport-231548-to-release-23.05
git checkout -b backport-231548-to-release-23.05
ancref=$(git merge-base 0d497d938046dce607171838fbad8170c8a514f9 5941d98418056ee01ca1f3bbaedcf12f366d8aec)
git cherry-pick -x $ancref..5941d98418056ee01ca1f3bbaedcf12f366d8aec
```
