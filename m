From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 9.0.2 -> 9.0.3
Date: Fri, 15 Jul 2022 23:02:23 +0000
Message-ID: <181592.c1186010986@nixpkgs.nixlore.dev>
In-Reply-To: <181592@nixpkgs.nixlore.dev>
References: <181592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181592#issuecomment-1186010986
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-181592-to-release-22.05 origin/release-22.05
cd .worktree/backport-181592-to-release-22.05
git checkout -b backport-181592-to-release-22.05
ancref=$(git merge-base e83851024e9347d1ee162bda07360639ce254e19 98751769066a062b24727e8c7d058ac8fe14f792)
git cherry-pick -x $ancref..98751769066a062b24727e8c7d058ac8fe14f792
```
