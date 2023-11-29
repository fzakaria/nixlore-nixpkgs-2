From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dualsensectl: init at 0.3
Date: Wed, 29 Nov 2023 12:35:33 +0000
Message-ID: <240340.c1831814849@nixpkgs.nixlore.dev>
In-Reply-To: <240340@nixpkgs.nixlore.dev>
References: <240340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240340#issuecomment-1831814849
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240340-to-release-23.05 origin/release-23.05
cd .worktree/backport-240340-to-release-23.05
git switch --create backport-240340-to-release-23.05
git cherry-pick -x acf482dde0c9400ca0d7a05e8d7e94665e5cba05
```
