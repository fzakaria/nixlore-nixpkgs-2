From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-pipewire-audio-capture: 1.1.0 -> 1.1.1
Date: Mon, 18 Sep 2023 14:01:36 +0000
Message-ID: <255760.c1723487296@nixpkgs.nixlore.dev>
In-Reply-To: <255760@nixpkgs.nixlore.dev>
References: <255760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255760#issuecomment-1723487296
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255760-to-release-23.05 origin/release-23.05
cd .worktree/backport-255760-to-release-23.05
git checkout -b backport-255760-to-release-23.05
ancref=$(git merge-base b6fb0591e004cb6ffa47ab4edee06da8a38f9500 f1d92463adf272abc01f1b6b4f687536dadc82de)
git cherry-pick -x $ancref..f1d92463adf272abc01f1b6b4f687536dadc82de
```
