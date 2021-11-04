From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Thu, 04 Nov 2021 14:48:52 +0000
Message-ID: <142850.c961095273@nixpkgs.nixlore.dev>
In-Reply-To: <142850@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#issuecomment-961095273
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142850-to-release-21.05 origin/release-21.05
cd .worktree/backport-142850-to-release-21.05
git checkout -b backport-142850-to-release-21.05
ancref=$(git merge-base 7cb82625b086d04cf5c40c964b6efd9e30125814 49193f4ad3b5b0d25109848045ebd6c215ec7d5e)
git cherry-pick -x $ancref..49193f4ad3b5b0d25109848045ebd6c215ec7d5e
```
