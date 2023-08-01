From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-hookshot: 4.4.0 -> 4.4.1
Date: Tue, 01 Aug 2023 01:16:39 +0000
Message-ID: <246326.c1659420402@nixpkgs.nixlore.dev>
In-Reply-To: <246326@nixpkgs.nixlore.dev>
References: <246326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246326#issuecomment-1659420402
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-246326-to-release-23.05 origin/release-23.05
cd .worktree/backport-246326-to-release-23.05
git checkout -b backport-246326-to-release-23.05
ancref=$(git merge-base a4c462eb141166109ce55ed60ea80fee1b907994 bcb347160cb0b728048a4435d674b8fb28a51a31)
git cherry-pick -x $ancref..bcb347160cb0b728048a4435d674b8fb28a51a31
```
