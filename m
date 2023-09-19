From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: 102.15.0-bb40 -> 102.15.1-bb41
Date: Tue, 19 Sep 2023 10:57:30 +0000
Message-ID: <255154.c1725278849@nixpkgs.nixlore.dev>
In-Reply-To: <255154@nixpkgs.nixlore.dev>
References: <255154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255154#issuecomment-1725278849
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255154-to-release-23.05 origin/release-23.05
cd .worktree/backport-255154-to-release-23.05
git checkout -b backport-255154-to-release-23.05
ancref=$(git merge-base fb0fd7a13fc377af080307e8e70c452b6b69b169 6a36d420f26d60539bd7131bf34c3afadf7a79e4)
git cherry-pick -x $ancref..6a36d420f26d60539bd7131bf34c3afadf7a79e4
```
