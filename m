From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.8.1 -> 2.9.0
Date: Sun, 20 Nov 2022 14:40:53 +0000
Message-ID: <201719.c1321149950@nixpkgs.nixlore.dev>
In-Reply-To: <201719@nixpkgs.nixlore.dev>
References: <201719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201719#issuecomment-1321149950
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-201719-to-release-22.05 origin/release-22.05
cd .worktree/backport-201719-to-release-22.05
git checkout -b backport-201719-to-release-22.05
ancref=$(git merge-base a14e29ab8186fa133e0e9923eab7cb29b3dc3c99 c2e17b7e5eaec26e53eba3869191688fa11064ce)
git cherry-pick -x $ancref..c2e17b7e5eaec26e53eba3869191688fa11064ce
```
