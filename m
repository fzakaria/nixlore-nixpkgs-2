From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxde: refactor
Date: Sun, 08 May 2022 00:42:26 +0000
Message-ID: <172000.c1120324032@nixpkgs.nixlore.dev>
In-Reply-To: <172000@nixpkgs.nixlore.dev>
References: <172000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172000#issuecomment-1120324032
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172000-to-release-21.11 origin/release-21.11
cd .worktree/backport-172000-to-release-21.11
git checkout -b backport-172000-to-release-21.11
ancref=$(git merge-base e78b11b18e2213e42c56510d2f702c41691b9b79 d51fa879756e4f79ae20e77b10a70360c6f8e340)
git cherry-pick -x $ancref..d51fa879756e4f79ae20e77b10a70360c6f8e340
```
