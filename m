From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Mon, 01 May 2023 16:01:07 +0000
Message-ID: <217132.c1529879898@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1529879898
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat my bad, sstp looks to have also fixed this across two separate MRs, probably needs this first too. https://gitlab.gnome.org/GNOME/network-manager-sstp/-/commit/da96f8ed5bf34c4949fdde58ca5e00cbf879b509

Considering both seem to get scarce releases, in my opinion it'd also be ok to update them to `unstable-$date` to simplify things. I'll take a look at doing that in a few days if no one gets there first, I just don't have the time tonight.
