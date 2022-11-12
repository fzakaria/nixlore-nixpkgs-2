From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: patch for CVE-2022-3647
Date: Sat, 12 Nov 2022 17:41:53 +0000
Message-ID: <200696.c1312536151@nixpkgs.nixlore.dev>
In-Reply-To: <200696@nixpkgs.nixlore.dev>
References: <200696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200696#issuecomment-1312536151
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200696-to-release-22.05 origin/release-22.05
cd .worktree/backport-200696-to-release-22.05
git checkout -b backport-200696-to-release-22.05
ancref=$(git merge-base 8a9eafcdfc6538614acd8e0c9914ab285604c2f6 c1135fc57de106496d14bfa4be1329741a705fa6)
git cherry-pick -x $ancref..c1135fc57de106496d14bfa4be1329741a705fa6
```
