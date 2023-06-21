From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 16.20.0 -> 16.20.1, 18.16.0 -> 18.16.1, 20.3.0 -> 20.3.1
Date: Wed, 21 Jun 2023 10:24:55 +0000
Message-ID: <238884.c1600583422@nixpkgs.nixlore.dev>
In-Reply-To: <238884@nixpkgs.nixlore.dev>
References: <238884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238884#issuecomment-1600583422
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-238884-to-release-23.05 origin/release-23.05
cd .worktree/backport-238884-to-release-23.05
git checkout -b backport-238884-to-release-23.05
ancref=$(git merge-base f96d41e499f0a03cfdcce14351c7302238780ef9 12bbce3e6c2b298892768d5fb99696b8bbf73ce2)
git cherry-pick -x $ancref..12bbce3e6c2b298892768d5fb99696b8bbf73ce2
```
