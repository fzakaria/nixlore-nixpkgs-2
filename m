From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{unstable,staging}: 7.2 -> 7.4,vkd3d: 1.2 -> 1.3
Date: Fri, 18 Mar 2022 17:40:10 +0000
Message-ID: <164621.c1072643080@nixpkgs.nixlore.dev>
In-Reply-To: <164621@nixpkgs.nixlore.dev>
References: <164621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164621#issuecomment-1072643080
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not at a PC so I can't check this but some remarks:
- You need to update the hash for staging as well; in the current state of the PR it will probably use cached 7.2 staging patches against 7.4 unstable wine.
- The mono version was already updated to 7.1.1 for unstable/staging, the mono version for stable should probably be kept as-is.
