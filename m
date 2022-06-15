From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.1.7 -> 0.1.8
Date: Wed, 15 Jun 2022 20:04:23 +0000
Message-ID: <177661.c1156879297@nixpkgs.nixlore.dev>
In-Reply-To: <177661@nixpkgs.nixlore.dev>
References: <177661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177661#issuecomment-1156879297
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-177661-to-release-22.05 origin/release-22.05
cd .worktree/backport-177661-to-release-22.05
git checkout -b backport-177661-to-release-22.05
ancref=$(git merge-base b1957596ff1c7aa8c55c4512b7ad1c9672502e8e 6b0f4f603c16a15f33566ce4bc3512e9b85159d3)
git cherry-pick -x $ancref..6b0f4f603c16a15f33566ce4bc3512e9b85159d3
```
