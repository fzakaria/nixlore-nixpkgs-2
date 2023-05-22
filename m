From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update email for emilytrau
Date: Mon, 22 May 2023 11:15:31 +0000
Message-ID: <233325.c1557032953@nixpkgs.nixlore.dev>
In-Reply-To: <233325@nixpkgs.nixlore.dev>
References: <233325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233325#issuecomment-1557032953
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-233325-to-release-22.11 origin/release-22.11
cd .worktree/backport-233325-to-release-22.11
git checkout -b backport-233325-to-release-22.11
ancref=$(git merge-base af56b152ea691a5d1993dcdb52f70b45e5821475 56bc1c4ec838238a340316cbe5e5dc9d0fa1ecf8)
git cherry-pick -x $ancref..56bc1c4ec838238a340316cbe5e5dc9d0fa1ecf8
```
