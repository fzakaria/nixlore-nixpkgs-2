From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.10.0 -> 0.10.1
Date: Mon, 18 Sep 2023 20:07:45 +0000
Message-ID: <255504.c1724294255@nixpkgs.nixlore.dev>
In-Reply-To: <255504@nixpkgs.nixlore.dev>
References: <255504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255504#issuecomment-1724294255
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255504-to-release-23.05 origin/release-23.05
cd .worktree/backport-255504-to-release-23.05
git checkout -b backport-255504-to-release-23.05
ancref=$(git merge-base 74b1db5164643b0165a9ad32a372d581c6ce9a80 c8b64f21ba7611ba123507cdd73735bd024df793)
git cherry-pick -x $ancref..c8b64f21ba7611ba123507cdd73735bd024df793
```
