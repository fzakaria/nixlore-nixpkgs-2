From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Sun, 26 Feb 2023 16:43:50 +0000
Message-ID: <218365.c1445405633@nixpkgs.nixlore.dev>
In-Reply-To: <218365@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#issuecomment-1445405633
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think these changes (at least the systemd ones) should have waited until someone on the systemd team OK'd it.

It's good that we're having this discussion now, but this is probably something that should have happened when the changes were originally proposed, so that e.g. the stateVersion change could have landed alongside the initial change, and not weeks later.
