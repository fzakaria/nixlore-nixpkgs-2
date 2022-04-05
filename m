From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add wrapGAppsHook
Date: Tue, 05 Apr 2022 10:05:09 +0000
Message-ID: <165440.c1088511653@nixpkgs.nixlore.dev>
In-Reply-To: <165440@nixpkgs.nixlore.dev>
References: <165440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165440#issuecomment-1088511653
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165440-to-release-21.11 origin/release-21.11
cd .worktree/backport-165440-to-release-21.11
git checkout -b backport-165440-to-release-21.11
ancref=$(git merge-base 3095b436555fd1cc50e58b1629019a026e23bcaa df6c3d06c1273820e75d49f427c1c5677211fcde)
git cherry-pick -x $ancref..df6c3d06c1273820e75d49f427c1c5677211fcde
```
