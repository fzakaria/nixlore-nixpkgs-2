From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: 0.5.1 -> 0.5.2
Date: Wed, 29 Mar 2023 06:09:44 +0000
Message-ID: <223626.c1488000017@nixpkgs.nixlore.dev>
In-Reply-To: <223626@nixpkgs.nixlore.dev>
References: <223626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223626#issuecomment-1488000017
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-223626-to-release-22.11 origin/release-22.11
cd .worktree/backport-223626-to-release-22.11
git checkout -b backport-223626-to-release-22.11
ancref=$(git merge-base d387c4912787106e88e17ac14f65b227a4fc0f9d d561b555b6c9e8dc6d6ad7262e286ae5d59ea670)
git cherry-pick -x $ancref..d561b555b6c9e8dc6d6ad7262e286ae5d59ea670
```
