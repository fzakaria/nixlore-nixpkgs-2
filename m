From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: 2.23.0 -> 2.23.2
Date: Fri, 15 Sep 2023 06:10:57 +0000
Message-ID: <254510.c1720730321@nixpkgs.nixlore.dev>
In-Reply-To: <254510@nixpkgs.nixlore.dev>
References: <254510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254510#issuecomment-1720730321
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254510-to-release-23.05 origin/release-23.05
cd .worktree/backport-254510-to-release-23.05
git checkout -b backport-254510-to-release-23.05
ancref=$(git merge-base a604b522be970c1c1d627908179e3ab229d82685 b26fa0ebdd833e4292a31b59a57c36b2bcca9e9e)
git cherry-pick -x $ancref..b26fa0ebdd833e4292a31b59a57c36b2bcca9e9e
```
