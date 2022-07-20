From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Wed, 20 Jul 2022 07:39:46 +0000
Message-ID: <181788.c1189936359@nixpkgs.nixlore.dev>
In-Reply-To: <181788@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#issuecomment-1189936359
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the meta and removed some uneeded buildInputs. Also added a wrapper because of [this call](https://github.com/Plagman/gamescope/blob/71717b2ce38805e18f1c51d5d443873ecf41e778/src/steamcompmgr.cpp#L2373-L2374), though it's only used for a debug flag it doesn't really increase the closure size so I think it's fine.
