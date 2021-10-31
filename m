From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.4.0 -> 2.4.1
Date: Sun, 31 Oct 2021 18:35:37 +0000
Message-ID: <143690.c955771069@nixpkgs.nixlore.dev>
In-Reply-To: <143690@nixpkgs.nixlore.dev>
References: <143690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143690#issuecomment-955771069
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143690-to-release-21.05 origin/release-21.05
cd .worktree/backport-143690-to-release-21.05
git checkout -b backport-143690-to-release-21.05
ancref=$(git merge-base bc193f80c437d2db9b7f2348dfae1e05ea756412 700c0c5be3ecfc58503a7efaf2e9bfa94c1150ea)
git cherry-pick -x $ancref..700c0c5be3ecfc58503a7efaf2e9bfa94c1150ea
```
