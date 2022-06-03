From: "alexghr" <alexghr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Fri, 03 Jun 2022 06:52:47 +0000
Message-ID: <176006.c1145646260@nixpkgs.nixlore.dev>
In-Reply-To: <176006@nixpkgs.nixlore.dev>
References: <176006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176006#issuecomment-1145646260
X-GitHub-Login: alexghr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for all of the notifications. I'll recreate the PR.

I realise this is one of the biggest and most active repos on Github but I think the docs could be improved somewhat to make it more clear to new contributors which branches they should base their changes on and which branch to target when opening a PR. At the moment the nixpkgs manual says "use your nixos channel as the base, then rebase to master" (no mention of merge bases) while the CONTRIBUTING document in this repo gives a hypothetical example of a rebase from master to staging. 

I'd suggest adding a note either in CONTRIBUTING or the nixpkgs manual (or both) directing new contributors to close their PRs before rebasing and recreating them until they get a handle on  the lifecycles of different branches in nixpkgs are and how backporting works here.
