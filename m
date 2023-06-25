From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.410 -> 6.0.411, dotnet-sdk_7: 7.0.304 -> 7.0.305
Date: Sun, 25 Jun 2023 12:36:43 +0000
Message-ID: <239426.c1606068029@nixpkgs.nixlore.dev>
In-Reply-To: <239426@nixpkgs.nixlore.dev>
References: <239426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239426#issuecomment-1606068029
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-239426-to-release-22.11 origin/release-22.11
cd .worktree/backport-239426-to-release-22.11
git checkout -b backport-239426-to-release-22.11
ancref=$(git merge-base 2fe5772bfa154c81b9792c91427ecb72f320b455 b6e0f9e050f01e8a9a0733c969926a9e01b521d5)
git cherry-pick -x $ancref..b6e0f9e050f01e8a9a0733c969926a9e01b521d5
```
