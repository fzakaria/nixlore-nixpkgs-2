From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-gui: 1.9.0 -> 1.10.0
Date: Fri, 10 Jun 2022 12:54:41 +0000
Message-ID: <176782.c1152328932@nixpkgs.nixlore.dev>
In-Reply-To: <176782@nixpkgs.nixlore.dev>
References: <176782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176782#issuecomment-1152328932
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176782-to-release-22.05 origin/release-22.05
cd .worktree/backport-176782-to-release-22.05
git checkout -b backport-176782-to-release-22.05
ancref=$(git merge-base 55cadbcfa313f4e160fbcf0fa751a6dc4e95e205 b71008099dc1a15eb0b3953e1479f71f039c700c)
git cherry-pick -x $ancref..b71008099dc1a15eb0b3953e1479f71f039c700c
```
