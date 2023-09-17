From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah-bin: mark insecure due to CVE-2023-4863
Date: Sun, 17 Sep 2023 00:04:20 +0000
Message-ID: <255339.c1722345860@nixpkgs.nixlore.dev>
In-Reply-To: <255339@nixpkgs.nixlore.dev>
References: <255339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255339#issuecomment-1722345860
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255339-to-release-23.05 origin/release-23.05
cd .worktree/backport-255339-to-release-23.05
git checkout -b backport-255339-to-release-23.05
ancref=$(git merge-base dc1668abd00fd03f9399f1e65d9a485b010405dc c0e3985db89e2a7c0ee1c61d64e7223bb0375f46)
git cherry-pick -x $ancref..c0e3985db89e2a7c0ee1c61d64e7223bb0375f46
```
