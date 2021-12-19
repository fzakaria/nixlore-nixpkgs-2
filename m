From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.2.1 -> 0.2.2
Date: Sun, 19 Dec 2021 14:58:47 +0000
Message-ID: <151068.c997406330@nixpkgs.nixlore.dev>
In-Reply-To: <151068@nixpkgs.nixlore.dev>
References: <151068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151068#issuecomment-997406330
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-151068-to-release-21.05 origin/release-21.05
cd .worktree/backport-151068-to-release-21.05
git checkout -b backport-151068-to-release-21.05
ancref=$(git merge-base 040d6eb51ac6357517558e343b7db8b9b5bf8d98 2593fe10f78ca27d534c118d173ace4b54552bc1)
git cherry-pick -x $ancref..2593fe10f78ca27d534c118d173ace4b54552bc1
```
