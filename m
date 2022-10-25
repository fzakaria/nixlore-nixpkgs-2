From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add patch for CVE-2022-3165
Date: Tue, 25 Oct 2022 18:27:16 +0000
Message-ID: <196479.c1290974590@nixpkgs.nixlore.dev>
In-Reply-To: <196479@nixpkgs.nixlore.dev>
References: <196479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196479#issuecomment-1290974590
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196479-to-release-22.05 origin/release-22.05
cd .worktree/backport-196479-to-release-22.05
git checkout -b backport-196479-to-release-22.05
ancref=$(git merge-base 965c7a6a58b9ce44f3b2cc2aa70db6afc4dc22dd ceee8090d1d0bf3561ab3a58e77f5c3970e8a8a3)
git cherry-pick -x $ancref..ceee8090d1d0bf3561ab3a58e77f5c3970e8a8a3
```
