From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-91-unwrapped: 91.3.0esr -> 91.4.0esr
Date: Wed, 08 Dec 2021 16:59:45 +0000
Message-ID: <149544.c988995831@nixpkgs.nixlore.dev>
In-Reply-To: <149544@nixpkgs.nixlore.dev>
References: <149544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149544#issuecomment-988995831
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149544-to-release-21.05 origin/release-21.05
cd .worktree/backport-149544-to-release-21.05
git checkout -b backport-149544-to-release-21.05
ancref=$(git merge-base ba60d0538554d9da5b03fe94976db626721ba923 8474bbde7480d3e284f6c7c39004610ea6370566)
git cherry-pick -x $ancref..8474bbde7480d3e284f6c7c39004610ea6370566
```
