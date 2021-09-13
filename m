From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: apply patch to run on Wayland
Date: Mon, 13 Sep 2021 17:02:31 +0000
Message-ID: <137666.c918391027@nixpkgs.nixlore.dev>
In-Reply-To: <137666@nixpkgs.nixlore.dev>
References: <137666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137666#issuecomment-918391027
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137666-to-release-21.05 origin/release-21.05
cd .worktree/backport-137666-to-release-21.05
git checkout -b backport-137666-to-release-21.05
ancref=$(git merge-base f01755b7a890fd1e86d5d9db6f235a22f4ccd26c c8f98ae697126ec5357e02e11381277ff0e4a0cf)
git cherry-pick -x $ancref..c8f98ae697126ec5357e02e11381277ff0e4a0cf
```
