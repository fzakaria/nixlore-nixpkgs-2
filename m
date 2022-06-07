From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: 19.0.0 -> 19.0.1
Date: Tue, 07 Jun 2022 05:28:25 +0000
Message-ID: <176599.c1148213236@nixpkgs.nixlore.dev>
In-Reply-To: <176599@nixpkgs.nixlore.dev>
References: <176599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176599#issuecomment-1148213236
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-176599-to-release-21.11 origin/release-21.11
cd .worktree/backport-176599-to-release-21.11
git checkout -b backport-176599-to-release-21.11
ancref=$(git merge-base 0858b1f26bd41c06314d35b77e8ded715de50208 60d0be36a11c3471ca8fee0ededa17944d187a29)
git cherry-pick -x $ancref..60d0be36a11c3471ca8fee0ededa17944d187a29
```
