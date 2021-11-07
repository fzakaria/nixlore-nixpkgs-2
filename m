From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 15:02:17 +0000
Message-ID: <144949.c962626230@nixpkgs.nixlore.dev>
In-Reply-To: <144949@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#issuecomment-962626230
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No offense taken. Surely there are a lot of opinions here. But i am open for discussion.

- `staging` is a good idea. I will try to exclude the packages (causing the massive rebuilds) into separate `staging`-PRs. And try to get the remaining packages merged into `master`.
- "treewide" is sounds good. Should i remove the "part 1"? i submitted few months ago a similar part 1.
- about formatting: i simply ran `nixpkgs-fmt` and if the diff is _minor_ applied it. I think this is something that is wanted for future PRs.
