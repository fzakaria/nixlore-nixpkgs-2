From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: update powernv kernel config
Date: Wed, 29 Sep 2021 00:43:34 +0000
Message-ID: <139284.c929728694@nixpkgs.nixlore.dev>
In-Reply-To: <139284@nixpkgs.nixlore.dev>
References: <139284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139284#issuecomment-929728694
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah good catch. I originally had a big shotgun enablement and had to distill it down to these options, looks like I didn't go far enough. I think the ATA and VirtIO menus still need to be manually enabled.
