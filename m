From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: 101.0.1 -> 102.0; firefox-esr-102: init at 102.0; firefox-esr-91: 91.10.0esr -> 91.11.0esr, spidermonkey: 91.10.0 -> 91.11.0; and more
Date: Mon, 27 Jun 2022 18:57:12 +0000
Message-ID: <179322.c1167758035@nixpkgs.nixlore.dev>
In-Reply-To: <179322@nixpkgs.nixlore.dev>
References: <179322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179322#issuecomment-1167758035
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179322-to-release-22.05 origin/release-22.05
cd .worktree/backport-179322-to-release-22.05
git checkout -b backport-179322-to-release-22.05
ancref=$(git merge-base ec5b885d953af00dbae3ef90114f8f47fdb4b968 d3d7ea1acea73cd70aa89f9c04ecc7cbf4ac1643)
git cherry-pick -x $ancref..d3d7ea1acea73cd70aa89f9c04ecc7cbf4ac1643
```
