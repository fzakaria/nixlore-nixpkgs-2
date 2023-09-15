From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beekeeper-studio: 3.6.2 -> 3.9.9, ultimate edition, linux-aarch64 platform
Date: Fri, 15 Sep 2023 15:03:45 +0000
Message-ID: <231313.c1721429556@nixpkgs.nixlore.dev>
In-Reply-To: <231313@nixpkgs.nixlore.dev>
References: <231313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231313#issuecomment-1721429556
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good at first glance, but this PR is now spread out over 5 commits, one of which is a merge from the main branch. Could you squash/rebase those together into one commit?

(nixpkgs-review is failing with `These packages do not exist: ost-result` for me, but that might be caused by the merge from master - generally we prefer to rebase instead of merge when fixing merge conflicts)
