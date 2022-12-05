From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: 12.1.0 -> 12.1.5
Date: Mon, 05 Dec 2022 15:05:36 +0000
Message-ID: <204468.c1337537101@nixpkgs.nixlore.dev>
In-Reply-To: <204468@nixpkgs.nixlore.dev>
References: <204468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204468#issuecomment-1337537101
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-204468-to-release-22.05 origin/release-22.05
cd .worktree/backport-204468-to-release-22.05
git checkout -b backport-204468-to-release-22.05
ancref=$(git merge-base bf4acff90836484c727bccfd04e1779bc53c6253 e28c015ba2f16c5d3062ddb98de27e52866cffc4)
git cherry-pick -x $ancref..e28c015ba2f16c5d3062ddb98de27e52866cffc4
```
