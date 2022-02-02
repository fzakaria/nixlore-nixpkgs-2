From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_495.46_=E2=86=92_510.47.03?=
Date: Wed, 02 Feb 2022 16:28:03 +0000
Message-ID: <157747.c1028119506@nixpkgs.nixlore.dev>
In-Reply-To: <157747@nixpkgs.nixlore.dev>
References: <157747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157747#issuecomment-1028119506
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157747-to-release-21.11 origin/release-21.11
cd .worktree/backport-157747-to-release-21.11
git checkout -b backport-157747-to-release-21.11
ancref=$(git merge-base f1e012775f644bc09839efb8ff907fc05e2cf9d0 729da07a8c7326f22722b5d38b95c4fe9766fa20)
git cherry-pick -x $ancref..729da07a8c7326f22722b5d38b95c4fe9766fa20
```
