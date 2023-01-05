From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: markdown transition fixes
Date: Thu, 05 Jan 2023 01:33:42 +0000
Message-ID: <208407.c1371633975@nixpkgs.nixlore.dev>
In-Reply-To: <208407@nixpkgs.nixlore.dev>
References: <208407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208407#issuecomment-1371633975
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208407-to-release-22.11 origin/release-22.11
cd .worktree/backport-208407-to-release-22.11
git checkout -b backport-208407-to-release-22.11
ancref=$(git merge-base c735db25e8fc3c4bb54d17db15d7049a3c593062 3c575a659f10a8564a1c4a661570ee933e31ea2e)
git cherry-pick -x $ancref..3c575a659f10a8564a1c4a661570ee933e31ea2e
```
