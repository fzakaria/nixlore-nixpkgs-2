From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_6: 6.0.413 -> 6.0.414, dotnet-sdk: 7.0.400 -> 7.0.401, dotnet-sdk_8: 8.0.100-preview.5.23303.2 -> 8.0.100-rc.1.23455.8
Date: Mon, 02 Oct 2023 11:29:53 +0000
Message-ID: <254991.c1742847076@nixpkgs.nixlore.dev>
In-Reply-To: <254991@nixpkgs.nixlore.dev>
References: <254991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254991#issuecomment-1742847076
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254991-to-release-23.05 origin/release-23.05
cd .worktree/backport-254991-to-release-23.05
git checkout -b backport-254991-to-release-23.05
ancref=$(git merge-base c3772a501fe1b4c1e0aed7da11a56676f261a262 ab466279f2f85293341206aa37b70ce541ce0f17)
git cherry-pick -x $ancref..ab466279f2f85293341206aa37b70ce541ce0f17
```
