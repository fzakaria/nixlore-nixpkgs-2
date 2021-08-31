From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_jenkins:_2.289.3_=E2=86=92_2.303.1?=
Date: Tue, 31 Aug 2021 12:04:58 +0000
Message-ID: <136202.c909173433@nixpkgs.nixlore.dev>
In-Reply-To: <136202@nixpkgs.nixlore.dev>
References: <136202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136202#issuecomment-909173433
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136202-to-release-21.05 origin/release-21.05
cd .worktree/backport-136202-to-release-21.05
git checkout -b backport-136202-to-release-21.05
ancref=$(git merge-base 8a2ec31e224de9461390cdd03e5e0b0290cdad0b 0dbb4d7bb2b1c219fa83fa426507966d7485f7a7)
git cherry-pick -x $ancref..0dbb4d7bb2b1c219fa83fa426507966d7485f7a7
```
