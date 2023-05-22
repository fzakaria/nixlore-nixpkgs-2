From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: init at 1.2.2
Date: Mon, 22 May 2023 19:50:52 +0000
Message-ID: <230388.c1557864765@nixpkgs.nixlore.dev>
In-Reply-To: <230388@nixpkgs.nixlore.dev>
References: <230388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230388#issuecomment-1557864765
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-230388-to-release-22.11 origin/release-22.11
cd .worktree/backport-230388-to-release-22.11
git checkout -b backport-230388-to-release-22.11
ancref=$(git merge-base 4d924a6b3376c5e3cae3ba8c971007bf736084c5 cc16bceffe7ff1d5e79d3f7c135781d25766d9b7)
git cherry-pick -x $ancref..cc16bceffe7ff1d5e79d3f7c135781d25766d9b7
```
