From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jansson: enable shared library installation
Date: Thu, 16 Jun 2022 09:14:22 +0000
Message-ID: <177063.c1157425790@nixpkgs.nixlore.dev>
In-Reply-To: <177063@nixpkgs.nixlore.dev>
References: <177063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177063#issuecomment-1157425790
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-177063-to-release-22.05 origin/release-22.05
cd .worktree/backport-177063-to-release-22.05
git checkout -b backport-177063-to-release-22.05
ancref=$(git merge-base d07b20daf3b496bfd9121c67eefb504e26ca7ac6 938f2ce1017ff1fdb25abec3f22a0821618af8cb)
git cherry-pick -x $ancref..938f2ce1017ff1fdb25abec3f22a0821618af8cb
```
