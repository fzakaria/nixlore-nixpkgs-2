From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: 0.0.18 -> 0.0.19
Date: Tue, 19 Sep 2023 20:28:48 +0000
Message-ID: <256123.c1726423229@nixpkgs.nixlore.dev>
In-Reply-To: <256123@nixpkgs.nixlore.dev>
References: <256123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256123#issuecomment-1726423229
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256123-to-release-23.05 origin/release-23.05
cd .worktree/backport-256123-to-release-23.05
git checkout -b backport-256123-to-release-23.05
ancref=$(git merge-base 02798bd86d2d5b3a3decf8e9f41af81676a7c291 109cf31261a0e3c242280dd078f34e3847a72cee)
git cherry-pick -x $ancref..109cf31261a0e3c242280dd078f34e3847a72cee
```
