From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{beta,devedition}-unwrapped: 114.0b7 -> 115.0b7
Date: Tue, 20 Jun 2023 22:20:18 +0000
Message-ID: <238309.c1599649807@nixpkgs.nixlore.dev>
In-Reply-To: <238309@nixpkgs.nixlore.dev>
References: <238309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238309#issuecomment-1599649807
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-238309-to-release-23.05 origin/release-23.05
cd .worktree/backport-238309-to-release-23.05
git checkout -b backport-238309-to-release-23.05
ancref=$(git merge-base fd414705bb267b9eb1c15d04353f942f4ddf147e e13e01a80af97cf4ee05b31e1e716a2ee3db427d)
git cherry-pick -x $ancref..e13e01a80af97cf4ee05b31e1e716a2ee3db427d
```
