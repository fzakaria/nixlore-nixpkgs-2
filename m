From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: remove redundant ipv6.ip6-privacy
Date: Fri, 19 Nov 2021 23:31:52 +0000
Message-ID: <139337.c974539259@nixpkgs.nixlore.dev>
In-Reply-To: <139337@nixpkgs.nixlore.dev>
References: <139337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139337#issuecomment-974539259
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139337-to-release-21.05 origin/release-21.05
cd .worktree/backport-139337-to-release-21.05
git checkout -b backport-139337-to-release-21.05
ancref=$(git merge-base 56e7135fde78b5e3cb3f96c2e107978ad3a666f5 31759dc4b74e667462b98b41e031fc2362d10428)
git cherry-pick -x $ancref..31759dc4b74e667462b98b41e031fc2362d10428
```
