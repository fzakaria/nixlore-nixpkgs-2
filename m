From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element: 1.11.37 -> 1.11.38
Date: Mon, 07 Aug 2023 20:12:23 +0000
Message-ID: <247778.c1668507249@nixpkgs.nixlore.dev>
In-Reply-To: <247778@nixpkgs.nixlore.dev>
References: <247778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247778#issuecomment-1668507249
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247778-to-release-23.05 origin/release-23.05
cd .worktree/backport-247778-to-release-23.05
git checkout -b backport-247778-to-release-23.05
ancref=$(git merge-base 6fca6f9d5b7c8a8bb872445e20a4294a6b025596 9d1f3b1f20990a3e22bfa57c749a0c693b29a4bb)
git cherry-pick -x $ancref..9d1f3b1f20990a3e22bfa57c749a0c693b29a4bb
```
