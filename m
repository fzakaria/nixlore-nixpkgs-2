From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cchardet: fix build on non-x86_64
Date: Tue, 08 Feb 2022 10:16:20 +0000
Message-ID: <158349.c1032439787@nixpkgs.nixlore.dev>
In-Reply-To: <158349@nixpkgs.nixlore.dev>
References: <158349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158349#issuecomment-1032439787
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-158349-to-release-21.11 origin/release-21.11
cd .worktree/backport-158349-to-release-21.11
git checkout -b backport-158349-to-release-21.11
ancref=$(git merge-base bcf0461ca9d7e094b17f3882eb601b95f5b13389 34afacfd7833cf7ab2dc7f7213d4fc73d0bc23d8)
git cherry-pick -x $ancref..34afacfd7833cf7ab2dc7f7213d4fc73d0bc23d8
```
