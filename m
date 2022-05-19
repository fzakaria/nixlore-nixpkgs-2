From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_webkitgtk:_2.36.1_=E2=86=92_2.36.2?=
Date: Thu, 19 May 2022 05:23:26 +0000
Message-ID: <173529.c1131213971@nixpkgs.nixlore.dev>
In-Reply-To: <173529@nixpkgs.nixlore.dev>
References: <173529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173529#issuecomment-1131213971
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-173529-to-release-21.11 origin/release-21.11
cd .worktree/backport-173529-to-release-21.11
git checkout -b backport-173529-to-release-21.11
ancref=$(git merge-base 71f5501528f25e4843c26d5fc9acedee333b98a6 26d7d7b5b2a21091f506507e0bf9f79c523433c4)
git cherry-pick -x $ancref..26d7d7b5b2a21091f506507e0bf9f79c523433c4
```
