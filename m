From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord,mailspring: mark as insecure (CVE-2023-4863)
Date: Sun, 01 Oct 2023 15:18:28 +0000
Message-ID: <258217.c1742112927@nixpkgs.nixlore.dev>
In-Reply-To: <258217@nixpkgs.nixlore.dev>
References: <258217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258217#issuecomment-1742112927
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258217-to-release-23.05 origin/release-23.05
cd .worktree/backport-258217-to-release-23.05
git checkout -b backport-258217-to-release-23.05
ancref=$(git merge-base efb9f8b2dc98338f1c6827487ad7fc8bbeb4f9f0 dddf103e809579a24346098f49fc9530454a492d)
git cherry-pick -x $ancref..dddf103e809579a24346098f49fc9530454a492d
```
