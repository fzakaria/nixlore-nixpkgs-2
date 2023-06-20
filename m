From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.89.1 -> 3.90
Date: Tue, 20 Jun 2023 20:13:13 +0000
Message-ID: <236270.c1599436181@nixpkgs.nixlore.dev>
In-Reply-To: <236270@nixpkgs.nixlore.dev>
References: <236270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236270#issuecomment-1599436181
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-236270-to-release-22.11 origin/release-22.11
cd .worktree/backport-236270-to-release-22.11
git checkout -b backport-236270-to-release-22.11
ancref=$(git merge-base 289d9cf8a7d58086328e78cfc29b267596a0a2de 2e5b94de00fa9735d6fe8d4892c8bee113f7a726)
git cherry-pick -x $ancref..2e5b94de00fa9735d6fe8d4892c8bee113f7a726
```
