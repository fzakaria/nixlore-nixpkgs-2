From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Tue, 05 Jul 2022 12:33:13 +0000
Message-ID: <179159.c1175006588@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1175006588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR that marked pyopenssl as broken went straight to master https://github.com/NixOS/nixpkgs/pull/172397 .

If the recent staging-next merge broke this due to dependency changes then this reflects aarch64-darwin in the support tier (https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-7-1) where it is the lowest possible.

With support tier 7 I don't think that extra work is justified in any way but arguable aarch64-darwin should really be tier 4 or 3 rather than 7. I still wouldn't really like to go that extra round for such a low tier support platform.

I don't think it would be fair or justified to push it into support tier 2 and if my wishes would be heard we would also move x86_64-darwin to support tier 3 mostly because fixing i686 is miles easier than darwin.
