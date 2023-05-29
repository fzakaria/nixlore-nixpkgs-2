From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nixops
Date: Mon, 29 May 2023 12:08:45 +0000
Message-ID: <234230.c1567057904@nixpkgs.nixlore.dev>
In-Reply-To: <234230@nixpkgs.nixlore.dev>
References: <234230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234230#issuecomment-1567057904
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-234230-to-release-22.11 origin/release-22.11
cd .worktree/backport-234230-to-release-22.11
git checkout -b backport-234230-to-release-22.11
ancref=$(git merge-base 0ddb02dc78cf8dd3e81b072070627269929737b1 7f3706f7e1cd6a9ef388733ae4c6d3b83df1ccc4)
git cherry-pick -x $ancref..7f3706f7e1cd6a9ef388733ae4c6d3b83df1ccc4
```
