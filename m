From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-discord-rpc: fix build on darwin
Date: Sun, 10 Jul 2022 18:12:00 +0000
Message-ID: <180923.c1179774155@nixpkgs.nixlore.dev>
In-Reply-To: <180923@nixpkgs.nixlore.dev>
References: <180923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180923#issuecomment-1179774155
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-180923-to-release-22.05 origin/release-22.05
cd .worktree/backport-180923-to-release-22.05
git checkout -b backport-180923-to-release-22.05
ancref=$(git merge-base 8adfc29685055843d3d8171d78417b53eb2198ce 6375863e93c634e3821b1e1781fd6e939abd0034)
git cherry-pick -x $ancref..6375863e93c634e3821b1e1781fd6e939abd0034
```
