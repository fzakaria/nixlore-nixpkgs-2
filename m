From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Mon, 11 Jul 2022 01:38:53 +0000
Message-ID: <178256.c1179866526@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1179866526
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Geh. What a waste of time.
So this got fixed when I changed libbpf to build from libelf to elfutils back in #175467 last month -- which just got merged a couple of days ago (thanks @vcunat!). And I was testing on nixpkgs right before that merge...

Nothing to see, move along... I've opened #181031 to revert this but I don't really care about it ultimately as I don't use any 32bit system, happy to let this be forgotten. I mean, I'd love to see if there are more regressions on this, but if I'm not getting notified of these failures that's just making more work for everyone.
