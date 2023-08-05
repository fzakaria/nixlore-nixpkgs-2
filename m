From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_17: init at 2.17.0
Date: Sat, 05 Aug 2023 19:16:40 +0000
Message-ID: <245279.c1666584561@nixpkgs.nixlore.dev>
In-Reply-To: <245279@nixpkgs.nixlore.dev>
References: <245279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245279#issuecomment-1666584561
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-245279-to-release-23.05 origin/release-23.05
cd .worktree/backport-245279-to-release-23.05
git checkout -b backport-245279-to-release-23.05
ancref=$(git merge-base 35f43f9532c4485661cb30737c8e721aa647e04e df4d4190de92f26d22bcc2a586d0e353bdbbf21b)
git cherry-pick -x $ancref..df4d4190de92f26d22bcc2a586d0e353bdbbf21b
```
