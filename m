From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}-{bin-}unwrapped: 117.0b5 -> 117.0b9
Date: Wed, 23 Aug 2023 19:05:34 +0000
Message-ID: <251010.c1690493518@nixpkgs.nixlore.dev>
In-Reply-To: <251010@nixpkgs.nixlore.dev>
References: <251010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251010#issuecomment-1690493518
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-251010-to-release-23.05 origin/release-23.05
cd .worktree/backport-251010-to-release-23.05
git checkout -b backport-251010-to-release-23.05
ancref=$(git merge-base f8529a3d98b6947c4dd475123c5f5c93c73453dd 78832009a4b6a463d1a099e9da29b2c9c860c403)
git cherry-pick -x $ancref..78832009a4b6a463d1a099e9da29b2c9c860c403
```
