From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeltachat: unstable-2021-05-22 -> unstable-2021-05-31
Date: Tue, 01 Jun 2021 20:59:09 +0000
Message-ID: <125081.c852440992@nixpkgs.nixlore.dev>
In-Reply-To: <125081@nixpkgs.nixlore.dev>
References: <125081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125081#issuecomment-852440992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125081-to-release-21.05 origin/release-21.05
cd .worktree/backport-125081-to-release-21.05
git checkout -b backport-125081-to-release-21.05
ancref=$(git merge-base 3600a82711987ac1267a96fd97974437b69f6806 5de82b83a35bd39995f616ebb0aacb184d888eab)
git cherry-pick -x $ancref..5de82b83a35bd39995f616ebb0aacb184d888eab
```
