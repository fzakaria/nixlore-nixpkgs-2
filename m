From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: enable nixpkgs-update to find update script
Date: Mon, 07 Nov 2022 21:20:56 +0000
Message-ID: <200075.c1306208833@nixpkgs.nixlore.dev>
In-Reply-To: <200075@nixpkgs.nixlore.dev>
References: <200075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200075#issuecomment-1306208833
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 
Updated the PR.
I had to remove the nix search path from the hashbang line, because we can't access `$0` there.
I assume the purpose was, to make sure the packages used via `nix-shell` come from the same nixpkgs version?
