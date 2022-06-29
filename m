From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar: 6.1.6 -> 6.1.7
Date: Wed, 29 Jun 2022 13:46:15 +0000
Message-ID: <179265.c1170001854@nixpkgs.nixlore.dev>
In-Reply-To: <179265@nixpkgs.nixlore.dev>
References: <179265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179265#issuecomment-1170001854
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-179265-to-release-21.11 origin/release-21.11
cd .worktree/backport-179265-to-release-21.11
git checkout -b backport-179265-to-release-21.11
ancref=$(git merge-base 8a87aa2284bbae7deae85b39934830f6057e9e01 2b9bd14ba9574010080f71bab649dc529cd71e4f)
git cherry-pick -x $ancref..2b9bd14ba9574010080f71bab649dc529cd71e4f
```
