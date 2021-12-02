From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.9.4 -> 1.9.5
Date: Thu, 02 Dec 2021 16:49:19 +0000
Message-ID: <147315.c984807639@nixpkgs.nixlore.dev>
In-Reply-To: <147315@nixpkgs.nixlore.dev>
References: <147315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147315#issuecomment-984807639
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147315-to-release-21.05 origin/release-21.05
cd .worktree/backport-147315-to-release-21.05
git checkout -b backport-147315-to-release-21.05
ancref=$(git merge-base b82fe8ab45ba4097451fefce889d3b710005ba21 e0eb89f3916ae5b5e8e3c45909df8c82383b622a)
git cherry-pick -x $ancref..e0eb89f3916ae5b5e8e3c45909df8c82383b622a
```
