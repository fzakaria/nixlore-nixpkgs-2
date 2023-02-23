From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.sip: 6.7.5 -> 6.7.7
Date: Thu, 23 Feb 2023 03:11:17 +0000
Message-ID: <217764.c1441162297@nixpkgs.nixlore.dev>
In-Reply-To: <217764@nixpkgs.nixlore.dev>
References: <217764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217764#issuecomment-1441162297
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-217764-to-release-22.11 origin/release-22.11
cd .worktree/backport-217764-to-release-22.11
git checkout -b backport-217764-to-release-22.11
ancref=$(git merge-base 7cec24480ea3f10690f752775fa52d693eb5ad6f 3d142abd143906342899a02b3d4ab66a61afb0f8)
git cherry-pick -x $ancref..3d142abd143906342899a02b3d4ab66a61afb0f8
```
