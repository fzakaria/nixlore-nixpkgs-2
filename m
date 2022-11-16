From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] mastodon: 3.5.3 -> 3.5.5
Date: Wed, 16 Nov 2022 10:48:14 +0000
Message-ID: <201309.c1316791988@nixpkgs.nixlore.dev>
In-Reply-To: <201309@nixpkgs.nixlore.dev>
References: <201309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201309#issuecomment-1316791988
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-201309-to-release-22.05 origin/release-22.05
cd .worktree/backport-201309-to-release-22.05
git checkout -b backport-201309-to-release-22.05
ancref=$(git merge-base 90ac6ad7d65c8486ee69f45dc695341933becedf 4227767a7689eec3057f2c47b8e73e299e87d4ee)
git cherry-pick -x $ancref..4227767a7689eec3057f2c47b8e73e299e87d4ee
```
