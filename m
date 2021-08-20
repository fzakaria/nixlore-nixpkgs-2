From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_u2f: 1.1.0 -> 1.1.1
Date: Fri, 20 Aug 2021 00:40:03 +0000
Message-ID: <125566.c902345315@nixpkgs.nixlore.dev>
In-Reply-To: <125566@nixpkgs.nixlore.dev>
References: <125566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125566#issuecomment-902345315
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125566-to-release-21.05 origin/release-21.05
cd .worktree/backport-125566-to-release-21.05
git checkout -b backport-125566-to-release-21.05
ancref=$(git merge-base 6fdb73a3b4ad4def8d8c3ca3578c06270f07cb9f b5afbd350dc54553376bfa29e693b680be3c39bd)
git cherry-pick -x $ancref..b5afbd350dc54553376bfa29e693b680be3c39bd
```
