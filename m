From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bump signal-desktop and signal-desktop-beta versions
Date: Tue, 13 Jun 2023 17:41:34 +0000
Message-ID: <226620.c1589757656@nixpkgs.nixlore.dev>
In-Reply-To: <226620@nixpkgs.nixlore.dev>
References: <226620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226620#issuecomment-1589757656
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-226620-to-release-22.11 origin/release-22.11
cd .worktree/backport-226620-to-release-22.11
git checkout -b backport-226620-to-release-22.11
ancref=$(git merge-base 484beb15dd5f7a5d3b1ad2a36dfaa325977b671b 6036c9910617bf470ff280779681285678bc0208)
git cherry-pick -x $ancref..6036c9910617bf470ff280779681285678bc0208
```
