From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.calver: init at 2022.6.26
Date: Sat, 10 Dec 2022 04:55:29 +0000
Message-ID: <205402.c1345132851@nixpkgs.nixlore.dev>
In-Reply-To: <205402@nixpkgs.nixlore.dev>
References: <205402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205402#issuecomment-1345132851
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-205402-to-release-22.05 origin/release-22.05
cd .worktree/backport-205402-to-release-22.05
git checkout -b backport-205402-to-release-22.05
ancref=$(git merge-base 116828f769c06c098fdc1c7a7f868426cd4a2e21 9928825c026e3759aa0c78f887190c24f116cfa8)
git cherry-pick -x $ancref..9928825c026e3759aa0c78f887190c24f116cfa8
```
