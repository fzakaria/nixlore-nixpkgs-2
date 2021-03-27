From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pygments: add patch for CVE-2021-27291
Date: Sat, 27 Mar 2021 22:23:38 +0000
Message-ID: <117810.c808810768@nixpkgs.nixlore.dev>
In-Reply-To: <117810@nixpkgs.nixlore.dev>
References: <117810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117810#issuecomment-808810768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if the 2.5 bump doesn't have breaking changes, I would much rather just take that.

Not sure what the "2.5 bump" means. We have 2.5 as the last version with python2 support. We either backport that patch or mark it as vulnerable IMO.
