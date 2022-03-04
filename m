From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 12.22.9 -> 12.22.10, 14.18.3 -> 14.19.0, 16.13.2 -> 16.14.0, 17.4.0 -> 17.5.0
Date: Fri, 04 Mar 2022 17:19:54 +0000
Message-ID: <159668.c1059363594@nixpkgs.nixlore.dev>
In-Reply-To: <159668@nixpkgs.nixlore.dev>
References: <159668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159668#issuecomment-1059363594
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159668-to-release-21.11 origin/release-21.11
cd .worktree/backport-159668-to-release-21.11
git checkout -b backport-159668-to-release-21.11
ancref=$(git merge-base 4bbc7561c33f6c1d3b1212e354a087479579c298 ec4b194eef1fbb244c57aa5d3d92078fad0c5631)
git cherry-pick -x $ancref..ec4b194eef1fbb244c57aa5d3d92078fad0c5631
```
