From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: 2022.11.4 -> 2022.11.5
Date: Fri, 02 Dec 2022 00:18:32 +0000
Message-ID: <203909.c1334608638@nixpkgs.nixlore.dev>
In-Reply-To: <203909@nixpkgs.nixlore.dev>
References: <203909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203909#issuecomment-1334608638
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-203909-to-release-22.11 origin/release-22.11
cd .worktree/backport-203909-to-release-22.11
git checkout -b backport-203909-to-release-22.11
ancref=$(git merge-base b2aeb9072b698553c2332e6bd6128eb0dce5e9ee 9855c146a2ed8e8846c8aa9f835f9411d31e0748)
git cherry-pick -x $ancref..9855c146a2ed8e8846c8aa9f835f9411d31e0748
```
