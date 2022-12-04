From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] storcli: 7.2106.00 -> 7.2309.00, perccli: 7.1910.00 -> 7.2110.00
Date: Sun, 04 Dec 2022 17:43:24 +0000
Message-ID: <204473.c1336476076@nixpkgs.nixlore.dev>
In-Reply-To: <204473@nixpkgs.nixlore.dev>
References: <204473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204473#issuecomment-1336476076
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-204473-to-release-22.05 origin/release-22.05
cd .worktree/backport-204473-to-release-22.05
git checkout -b backport-204473-to-release-22.05
ancref=$(git merge-base 49f29b0abcb7b9272fe01f9fc031012a69029d54 bdd6f483ae280fa0990406fd117dc21bbf407f07)
git cherry-pick -x $ancref..bdd6f483ae280fa0990406fd117dc21bbf407f07
```
