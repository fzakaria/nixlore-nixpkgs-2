From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eris-go: 20230729 -> 20230914
Date: Fri, 13 Oct 2023 13:16:24 +0000
Message-ID: <255289.c1761504590@nixpkgs.nixlore.dev>
In-Reply-To: <255289@nixpkgs.nixlore.dev>
References: <255289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255289#issuecomment-1761504590
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255289-to-release-23.05 origin/release-23.05
cd .worktree/backport-255289-to-release-23.05
git checkout -b backport-255289-to-release-23.05
ancref=$(git merge-base 7b737acb4afe4a1222a154746b519eb2f79f6b0e e1c5111a10bc6a1c6f37a742d97db4d7914e1c15)
git cherry-pick -x $ancref..e1c5111a10bc6a1c6f37a742d97db4d7914e1c15
```
