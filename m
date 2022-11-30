From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NetBox avoid usage of base dir for dynamic content, fix LDAP configuration
Date: Wed, 30 Nov 2022 10:41:48 +0000
Message-ID: <200023.c1331954155@nixpkgs.nixlore.dev>
In-Reply-To: <200023@nixpkgs.nixlore.dev>
References: <200023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200023#issuecomment-1331954155
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200023-to-release-22.05 origin/release-22.05
cd .worktree/backport-200023-to-release-22.05
git checkout -b backport-200023-to-release-22.05
ancref=$(git merge-base 25528d7ae1d576b25b066be30c2ebcfa8bb28c59 5a040c1991ae4e669369c73d39abe7528b5c4253)
git cherry-pick -x $ancref..5a040c1991ae4e669369c73d39abe7528b5c4253
```
