From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: add patches for CVE-2022-39269 & CVE-2022-39244
Date: Wed, 26 Oct 2022 23:20:23 +0000
Message-ID: <197782.c1292766574@nixpkgs.nixlore.dev>
In-Reply-To: <197782@nixpkgs.nixlore.dev>
References: <197782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197782#issuecomment-1292766574
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-197782-to-release-22.05 origin/release-22.05
cd .worktree/backport-197782-to-release-22.05
git checkout -b backport-197782-to-release-22.05
ancref=$(git merge-base 6c10d52d0d138765b3cb1cd73e52144721e20989 91a37f5d6df6e1dbbda2dfe788a2d305bad11eb4)
git cherry-pick -x $ancref..91a37f5d6df6e1dbbda2dfe788a2d305bad11eb4
```
