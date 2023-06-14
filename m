From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pynitrokey: 0.4.37 -> 0.4.38, python3Packages.click-aliases: init at 1.0.1
Date: Wed, 14 Jun 2023 12:30:39 +0000
Message-ID: <237335.c1591100709@nixpkgs.nixlore.dev>
In-Reply-To: <237335@nixpkgs.nixlore.dev>
References: <237335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237335#issuecomment-1591100709
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237335-to-release-23.05 origin/release-23.05
cd .worktree/backport-237335-to-release-23.05
git checkout -b backport-237335-to-release-23.05
ancref=$(git merge-base ed551f4ecf4cb0989c1249619ffc5a6e59608152 269c517fe89b42c97de1bf86ae5a441ed7136b9e)
git cherry-pick -x $ancref..269c517fe89b42c97de1bf86ae5a441ed7136b9e
```
