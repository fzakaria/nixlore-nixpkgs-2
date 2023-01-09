From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isso: unbreak on aarch64-darwin
Date: Mon, 09 Jan 2023 10:28:22 +0000
Message-ID: <209791.c1375400091@nixpkgs.nixlore.dev>
In-Reply-To: <209791@nixpkgs.nixlore.dev>
References: <209791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209791#issuecomment-1375400091
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-209791-to-release-22.11 origin/release-22.11
cd .worktree/backport-209791-to-release-22.11
git checkout -b backport-209791-to-release-22.11
ancref=$(git merge-base aa1d74709f5dac623adb4d48fdfb27cc2c92a4d4 9696ca8fd9973a243f2a379ba8da82b4b706b4f0)
git cherry-pick -x $ancref..9696ca8fd9973a243f2a379ba8da82b4b706b4f0
```
