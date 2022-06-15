From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_liblouis:_3.21.0_=E2=86=92_3.22.0?=
Date: Wed, 15 Jun 2022 11:09:16 +0000
Message-ID: <177570.c1156335133@nixpkgs.nixlore.dev>
In-Reply-To: <177570@nixpkgs.nixlore.dev>
References: <177570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177570#issuecomment-1156335133
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-177570-to-release-22.05 origin/release-22.05
cd .worktree/backport-177570-to-release-22.05
git checkout -b backport-177570-to-release-22.05
ancref=$(git merge-base 0d27868e91f821111be5cacfdc3166e932cfd429 0631bf9509f1afcf02edba3ef51326093229ee23)
git cherry-pick -x $ancref..0631bf9509f1afcf02edba3ef51326093229ee23
```
