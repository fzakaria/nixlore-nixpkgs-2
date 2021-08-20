From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pgsync:_0.6.6_=E2=86=92_0.6.7?=
Date: Fri, 20 Aug 2021 07:15:14 +0000
Message-ID: <124686.c902487095@nixpkgs.nixlore.dev>
In-Reply-To: <124686@nixpkgs.nixlore.dev>
References: <124686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124686#issuecomment-902487095
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124686-to-release-21.05 origin/release-21.05
cd .worktree/backport-124686-to-release-21.05
git checkout -b backport-124686-to-release-21.05
ancref=$(git merge-base f9b26b91a44df64e8e6c03ed2236c7f7b6a56d35 9306886e94364949c48fa10dbbd39d811353fea5)
git cherry-pick -x $ancref..9306886e94364949c48fa10dbbd39d811353fea5
```
