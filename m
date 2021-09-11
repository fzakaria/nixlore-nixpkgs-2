From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_android-studio:_2020.3.1.23_=E2=86=92_2020.3.1.?= =?utf-8?q?24?=
Date: Sat, 11 Sep 2021 18:33:33 +0000
Message-ID: <136606.c917453383@nixpkgs.nixlore.dev>
In-Reply-To: <136606@nixpkgs.nixlore.dev>
References: <136606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136606#issuecomment-917453383
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136606-to-release-21.05 origin/release-21.05
cd .worktree/backport-136606-to-release-21.05
git checkout -b backport-136606-to-release-21.05
ancref=$(git merge-base c9b7098690cb4959031822312ae4d200ab83c2c3 a53cae021ab54d9bcbdadffb98a063ef36ef3858)
git cherry-pick -x $ancref..a53cae021ab54d9bcbdadffb98a063ef36ef3858
```
