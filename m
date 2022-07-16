From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.100 -> 1.1.181
Date: Sat, 16 Jul 2022 21:53:05 +0000
Message-ID: <181263.c1186302315@nixpkgs.nixlore.dev>
In-Reply-To: <181263@nixpkgs.nixlore.dev>
References: <181263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181263#issuecomment-1186302315
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-181263-to-release-22.05 origin/release-22.05
cd .worktree/backport-181263-to-release-22.05
git checkout -b backport-181263-to-release-22.05
ancref=$(git merge-base 2354076f8198f2989a3bbb4003ff150ede066df2 4429ea6603ef49f968dd822e9e148233ad0b22e1)
git cherry-pick -x $ancref..4429ea6603ef49f968dd822e9e148233ad0b22e1
```
