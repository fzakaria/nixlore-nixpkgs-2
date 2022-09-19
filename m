From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_8_16: 8.16+rc1 -> 8.16.0
Date: Mon, 19 Sep 2022 07:21:45 +0000
Message-ID: <189997.c1250657806@nixpkgs.nixlore.dev>
In-Reply-To: <189997@nixpkgs.nixlore.dev>
References: <189997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189997#issuecomment-1250657806
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189997-to-release-22.05 origin/release-22.05
cd .worktree/backport-189997-to-release-22.05
git checkout -b backport-189997-to-release-22.05
ancref=$(git merge-base 3dc837ee47f8c59bcc457191a3835833c5e675f5 a037a50b4696632977dadd61747b02492a109478)
git cherry-pick -x $ancref..a037a50b4696632977dadd61747b02492a109478
```
