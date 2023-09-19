From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala_3: 3.3.0 -> 3.3.1, scala_2_13: 2.13.11 -> 2.13.12
Date: Tue, 19 Sep 2023 04:47:49 +0000
Message-ID: <254688.c1724825809@nixpkgs.nixlore.dev>
In-Reply-To: <254688@nixpkgs.nixlore.dev>
References: <254688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254688#issuecomment-1724825809
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254688-to-release-23.05 origin/release-23.05
cd .worktree/backport-254688-to-release-23.05
git checkout -b backport-254688-to-release-23.05
ancref=$(git merge-base 1ee50a29288f768c55211963be8040671814986d 8ff38d746d1236bf87aae3a8885fcbdd08e23d5d)
git cherry-pick -x $ancref..8ff38d746d1236bf87aae3a8885fcbdd08e23d5d
```
