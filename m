From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: patch to fix xkb layout crash
Date: Mon, 24 Apr 2023 10:10:29 +0000
Message-ID: <227077.c1519840213@nixpkgs.nixlore.dev>
In-Reply-To: <227077@nixpkgs.nixlore.dev>
References: <227077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227077#issuecomment-1519840213
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227077-to-release-22.11 origin/release-22.11
cd .worktree/backport-227077-to-release-22.11
git checkout -b backport-227077-to-release-22.11
ancref=$(git merge-base 84653ac6c75d5bafd9b656a5f5433777862a07e8 df8e7b62b251761b47babb11d75e9def24bef431)
git cherry-pick -x $ancref..df8e7b62b251761b47babb11d75e9def24bef431
```
