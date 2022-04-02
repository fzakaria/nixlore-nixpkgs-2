From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: CVE-2021-38296
Date: Sat, 02 Apr 2022 15:13:57 +0000
Message-ID: <166770.c1086659857@nixpkgs.nixlore.dev>
In-Reply-To: <166770@nixpkgs.nixlore.dev>
References: <166770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166770#issuecomment-1086659857
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-166770-to-release-21.11 origin/release-21.11
cd .worktree/backport-166770-to-release-21.11
git checkout -b backport-166770-to-release-21.11
ancref=$(git merge-base ee1c4365d1dbdb595a175e0d7c5cdc3e4910482e ff86a2f24f26bf8846a90e43f273d56e75103ab8)
git cherry-pick -x $ancref..ff86a2f24f26bf8846a90e43f273d56e75103ab8
```
