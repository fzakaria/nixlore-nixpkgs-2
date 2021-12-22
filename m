From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coqPackages.paco:_4.1.1_=E2=86=92_4.1.2?=
Date: Wed, 22 Dec 2021 18:14:59 +0000
Message-ID: <151786.c999773393@nixpkgs.nixlore.dev>
In-Reply-To: <151786@nixpkgs.nixlore.dev>
References: <151786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151786#issuecomment-999773393
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-151786-to-release-21.11 origin/release-21.11
cd .worktree/backport-151786-to-release-21.11
git checkout -b backport-151786-to-release-21.11
ancref=$(git merge-base b67a793b82cecb80b517d37a7f655de468f36c11 1a43a19e595d94d80d7d10c6643d0fc136f231d4)
git cherry-pick -x $ancref..1a43a19e595d94d80d7d10c6643d0fc136f231d4
```
