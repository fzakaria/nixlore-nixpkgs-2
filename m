From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sofia_sip: 1.13.10 -> 1.13.12
Date: Mon, 30 Jan 2023 03:09:30 +0000
Message-ID: <208571.c1407926434@nixpkgs.nixlore.dev>
In-Reply-To: <208571@nixpkgs.nixlore.dev>
References: <208571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208571#issuecomment-1407926434
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208571-to-release-22.11 origin/release-22.11
cd .worktree/backport-208571-to-release-22.11
git checkout -b backport-208571-to-release-22.11
ancref=$(git merge-base 112e7c9a8ea414ed1fe087c9906662bf9aa4dbb7 558821eb1f896e6a26154bd5151dbc0aba17c86d)
git cherry-pick -x $ancref..558821eb1f896e6a26154bd5151dbc0aba17c86d
```
