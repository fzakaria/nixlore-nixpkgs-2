From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.5.1 -> 1.5.2
Date: Sun, 20 Feb 2022 15:35:50 +0000
Message-ID: <160865.c1046263626@nixpkgs.nixlore.dev>
In-Reply-To: <160865@nixpkgs.nixlore.dev>
References: <160865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160865#issuecomment-1046263626
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep as far as I remember there are some breaking changes with the version
currently on 21.11. I will take a look to backport the fix on Monday.

Le dim. 20 févr. 2022 à 14:52, github-actions[bot] ***@***.***>
a écrit :

> Backport failed for release-21.11, because it was unable to cherry-pick
> the commit(s).
>
> Please cherry-pick the changes locally.
>
> git fetch origin release-21.11
> git worktree add -d .worktree/backport-160865-to-release-21.11 origin/release-21.11cd .worktree/backport-160865-to-release-21.11
> git checkout -b backport-160865-to-release-21.11
> ancref=$(git merge-base 62aa9182375579b3e72b13e6cd98fcb5d36c6315 95fbeff9accf39296e6eadaba0c2acf6c12f1f67)
> git cherry-pick -x $ancref..95fbeff9accf39296e6eadaba0c2acf6c12f1f67
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/160865#issuecomment-1046241899>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFUDZ3CWHVVC6C3ULVVDL3U4DWGLANCNFSM5O2INR7Q>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
