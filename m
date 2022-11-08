From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-51 -> 7.1.0-52
Date: Tue, 08 Nov 2022 14:35:31 +0000
Message-ID: <200099.c1307319033@nixpkgs.nixlore.dev>
In-Reply-To: <200099@nixpkgs.nixlore.dev>
References: <200099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200099#issuecomment-1307319033
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200099-to-release-22.05 origin/release-22.05
cd .worktree/backport-200099-to-release-22.05
git checkout -b backport-200099-to-release-22.05
ancref=$(git merge-base c93efc89ea3a67b081e39969b05f306f50f97397 55ba51375bf8a26304464126a1c406bd8ee04bb8)
git cherry-pick -x $ancref..55ba51375bf8a26304464126a1c406bd8ee04bb8
```
