From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.prisma: 4.13.0 -> 5.0.0
Date: Mon, 17 Jul 2023 07:08:18 +0000
Message-ID: <243100.c1637492674@nixpkgs.nixlore.dev>
In-Reply-To: <243100@nixpkgs.nixlore.dev>
References: <243100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243100#issuecomment-1637492674
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (in the future, @ everyone on the list or they probably won't see it)

Ah, got it, thanks for the tip.

FWIW, Julius (pimeys) is not working at Prisma anymore so I'm not sure if he's still interested in being a maintainer of the nix package (I can contact him and ask if he'd rather prefer to be removed from the list), and Tom is on sabbatical right now, so you are most probably the only maintainer who can review the PR at the moment.

> This seems to be working fine for me on x86_64 NixOS 23.05, but I didn't test with NixOS master.

I prepared the PR a bit hastily on darwin, I can test it properly on both aarch64 and x86_64 NixOS later today.
