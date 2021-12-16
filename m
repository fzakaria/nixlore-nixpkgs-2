From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-*: 1.9.6 -> 1.9.7
Date: Thu, 16 Dec 2021 07:45:35 +0000
Message-ID: <150558.c995520087@nixpkgs.nixlore.dev>
In-Reply-To: <150558@nixpkgs.nixlore.dev>
References: <150558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150558#issuecomment-995520087
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-150558-to-release-21.11 origin/release-21.11
cd .worktree/backport-150558-to-release-21.11
git checkout -b backport-150558-to-release-21.11
ancref=$(git merge-base fe9611259761e7d0f5d58ab66518991b5f39860a 691111d99ff41e0e1bf70d4199302fe305919b73)
git cherry-pick -x $ancref..691111d99ff41e0e1bf70d4199302fe305919b73
```
