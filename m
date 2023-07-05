From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.10.8 -> 0.10.9
Date: Wed, 05 Jul 2023 12:13:23 +0000
Message-ID: <239083.c1621636401@nixpkgs.nixlore.dev>
In-Reply-To: <239083@nixpkgs.nixlore.dev>
References: <239083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239083#issuecomment-1621636401
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-239083-to-release-23.05 origin/release-23.05
cd .worktree/backport-239083-to-release-23.05
git checkout -b backport-239083-to-release-23.05
ancref=$(git merge-base 6e5936969052d3caf4a624ad62ec8186ce9ad63b 00ea4037bf72c6f9b859e05cd1858e5de1ddf5b4)
git cherry-pick -x $ancref..00ea4037bf72c6f9b859e05cd1858e5de1ddf5b4
```
