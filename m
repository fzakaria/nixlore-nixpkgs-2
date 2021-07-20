From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.9.8 -> 0.9.9
Date: Tue, 20 Jul 2021 20:26:55 +0000
Message-ID: <130823.c883676304@nixpkgs.nixlore.dev>
In-Reply-To: <130823@nixpkgs.nixlore.dev>
References: <130823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130823#issuecomment-883676304
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130823-to-release-21.05 origin/release-21.05
cd .worktree/backport-130823-to-release-21.05
git checkout -b backport-130823-to-release-21.05
ancref=$(git merge-base 1b9783191b8f5cef2b8ddcd8d3526a740b19a5f0 74090eb68a2fd8e0a6ef0000f36a784ed2d27194)
git cherry-pick -x $ancref..74090eb68a2fd8e0a6ef0000f36a784ed2d27194
```
