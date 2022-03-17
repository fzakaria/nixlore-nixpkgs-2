From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.2.4 -> 0.3.0
Date: Thu, 17 Mar 2022 08:23:55 +0000
Message-ID: <164501.c1070527852@nixpkgs.nixlore.dev>
In-Reply-To: <164501@nixpkgs.nixlore.dev>
References: <164501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164501#issuecomment-1070527852
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164501-to-release-21.11 origin/release-21.11
cd .worktree/backport-164501-to-release-21.11
git checkout -b backport-164501-to-release-21.11
ancref=$(git merge-base 0fcf66c74a484e5ae5aa87d45f696638de8bd557 6eaadbe4c3bba6d9471c890faffa276b4e957088)
git cherry-pick -x $ancref..6eaadbe4c3bba6d9471c890faffa276b4e957088
```
