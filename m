From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Mon, 27 May 2024 21:00:19 +0000
Message-ID: <252015.c2134042870@nixpkgs.nixlore.dev>
In-Reply-To: <252015@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#issuecomment-2134042870
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-252015-to-release-23.11 origin/release-23.11
cd .worktree/backport-252015-to-release-23.11
git switch --create backport-252015-to-release-23.11
git cherry-pick -x 21269ffbf6b6eb0385ad2829e5421e1bfd0ad9e1 3c049266e7ae0110e49d9cd7a618b0dc82f9845e
```
