From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.39.1 -> 2.39.2
Date: Tue, 14 Feb 2023 21:03:42 +0000
Message-ID: <216373.c1430375119@nixpkgs.nixlore.dev>
In-Reply-To: <216373@nixpkgs.nixlore.dev>
References: <216373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216373#issuecomment-1430375119
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-216373-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-216373-to-staging-22.11
git checkout -b backport-216373-to-staging-22.11
ancref=$(git merge-base 6f9fd8585b0807774e3f722c7ec15efb8654e7a3 2f4f74d3dbedfd604b8a33713ae6a4bf84195fbe)
git cherry-pick -x $ancref..2f4f74d3dbedfd604b8a33713ae6a4bf84195fbe
```
