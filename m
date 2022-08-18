From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.9.1 -> 0.9.3
Date: Thu, 18 Aug 2022 01:06:16 +0000
Message-ID: <186591.c1218831173@nixpkgs.nixlore.dev>
In-Reply-To: <186591@nixpkgs.nixlore.dev>
References: <186591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186591#issuecomment-1218831173
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-186591-to-release-22.05 origin/release-22.05
cd .worktree/backport-186591-to-release-22.05
git checkout -b backport-186591-to-release-22.05
ancref=$(git merge-base 7b4875cfd37f16107d527d71eefdfb2d8b74505d 16f38da8d60f527631145ec32ee0df136994c913)
git cherry-pick -x $ancref..16f38da8d60f527631145ec32ee0df136994c913
```
