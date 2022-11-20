From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigi: 3.4.3 -> 3.5.0
Date: Sun, 20 Nov 2022 04:08:14 +0000
Message-ID: <200806.c1321033300@nixpkgs.nixlore.dev>
In-Reply-To: <200806@nixpkgs.nixlore.dev>
References: <200806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200806#issuecomment-1321033300
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200806-to-release-22.05 origin/release-22.05
cd .worktree/backport-200806-to-release-22.05
git checkout -b backport-200806-to-release-22.05
ancref=$(git merge-base 1090462258b94bf22b06b8389de09847e26e5c72 3f76f26bef306f4184884fe92ece36b6f9975996)
git cherry-pick -x $ancref..3f76f26bef306f4184884fe92ece36b6f9975996
```
