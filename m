From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Signal desktop 6.5.0 and signal desktop beta 6.6.0 beta.1
Date: Sat, 11 Feb 2023 11:59:43 +0000
Message-ID: <215638.c1426716962@nixpkgs.nixlore.dev>
In-Reply-To: <215638@nixpkgs.nixlore.dev>
References: <215638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215638#issuecomment-1426716962
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215638-to-release-22.11 origin/release-22.11
cd .worktree/backport-215638-to-release-22.11
git checkout -b backport-215638-to-release-22.11
ancref=$(git merge-base df4ff1aaf8c468845a4318a253db54da4ea4ca3d 334c645375a166f9144797fc482cb1f1a585ae51)
git cherry-pick -x $ancref..334c645375a166f9144797fc482cb1f1a585ae51
```
