From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toybox: fix Libsystem inconsistency properly
Date: Mon, 16 Jan 2023 13:36:07 +0000
Message-ID: <211074.c1384072405@nixpkgs.nixlore.dev>
In-Reply-To: <211074@nixpkgs.nixlore.dev>
References: <211074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211074#issuecomment-1384072405
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-211074-to-release-22.11 origin/release-22.11
cd .worktree/backport-211074-to-release-22.11
git checkout -b backport-211074-to-release-22.11
ancref=$(git merge-base a7bcc949ad1412181123766607917cc8c933d23e e583172fcb0ba144bad69ff47db18a5282c7cd86)
git cherry-pick -x $ancref..e583172fcb0ba144bad69ff47db18a5282c7cd86
```
