From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord{,-ptb,-canary}: add derivations for {x86_64,aarch64}-darwin
Date: Sat, 12 Feb 2022 15:41:51 +0000
Message-ID: <155020.c1037262004@nixpkgs.nixlore.dev>
In-Reply-To: <155020@nixpkgs.nixlore.dev>
References: <155020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155020#issuecomment-1037262004
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155020-to-release-21.11 origin/release-21.11
cd .worktree/backport-155020-to-release-21.11
git checkout -b backport-155020-to-release-21.11
ancref=$(git merge-base b65da092044b172f229bc611eabcbe212a1018c1 8a6cde9143085d40886de34037c913323984e7f4)
git cherry-pick -x $ancref..8a6cde9143085d40886de34037c913323984e7f4
```
