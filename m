From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.5 -> 1.5.7; containerd_1_4: 1.4.9 -> 1.4.11
Date: Wed, 20 Oct 2021 13:06:38 +0000
Message-ID: <140501.c947647789@nixpkgs.nixlore.dev>
In-Reply-To: <140501@nixpkgs.nixlore.dev>
References: <140501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140501#issuecomment-947647789
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140501-to-release-21.05 origin/release-21.05
cd .worktree/backport-140501-to-release-21.05
git checkout -b backport-140501-to-release-21.05
ancref=$(git merge-base 86a3d865f4b05fb8c913980b6d470802e70fe577 ccdde0a882e026a15a5142727bcdf2c95e4b68f2)
git cherry-pick -x $ancref..ccdde0a882e026a15a5142727bcdf2c95e4b68f2
```
