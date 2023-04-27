From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.8.1 -> 7.8.3
Date: Thu, 27 Apr 2023 20:56:07 +0000
Message-ID: <228485.c1526444508@nixpkgs.nixlore.dev>
In-Reply-To: <228485@nixpkgs.nixlore.dev>
References: <228485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228485#issuecomment-1526444508
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-228485-to-release-22.11 origin/release-22.11
cd .worktree/backport-228485-to-release-22.11
git checkout -b backport-228485-to-release-22.11
ancref=$(git merge-base d27f79a28f1e3da57436c3dfe1ccda5f78e3860f 9d9fa0066443d94fddd9db53737f1af53fa7245c)
git cherry-pick -x $ancref..9d9fa0066443d94fddd9db53737f1af53fa7245c
```
