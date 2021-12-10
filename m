From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.9.5 -> 1.9.6
Date: Fri, 10 Dec 2021 11:06:12 +0000
Message-ID: <149091.c990875910@nixpkgs.nixlore.dev>
In-Reply-To: <149091@nixpkgs.nixlore.dev>
References: <149091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149091#issuecomment-990875910
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149091-to-release-21.05 origin/release-21.05
cd .worktree/backport-149091-to-release-21.05
git checkout -b backport-149091-to-release-21.05
ancref=$(git merge-base 237adfc14ee0dba5b109f898df331254f963141a 6f0fb4fe8ec8c361bc3265b383029a483623f432)
git cherry-pick -x $ancref..6f0fb4fe8ec8c361bc3265b383029a483623f432
```
