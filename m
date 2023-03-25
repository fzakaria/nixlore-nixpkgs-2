From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsm-client: 8.1.17.0 -> 8.1.17.2 (security update)
Date: Sat, 25 Mar 2023 10:20:35 +0000
Message-ID: <222073.c1483787313@nixpkgs.nixlore.dev>
In-Reply-To: <222073@nixpkgs.nixlore.dev>
References: <222073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222073#issuecomment-1483787313
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-222073-to-release-22.11 origin/release-22.11
cd .worktree/backport-222073-to-release-22.11
git checkout -b backport-222073-to-release-22.11
ancref=$(git merge-base f212d73bf4f98cddab7326f497f862cd79ed4ec5 211a963855e0d6716d40babc4ded8f7aa707d401)
git cherry-pick -x $ancref..211a963855e0d6716d40babc4ded8f7aa707d401
```
