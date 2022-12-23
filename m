From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Fri, 23 Dec 2022 12:58:41 +0000
Message-ID: <202526.c1363932430@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1363932430
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is also the kind of hardware that was heavily advertised by some cloud operators, and still is! I can start renting a "fresh new" (used) dedicated server without SSE4.x support without actually searching for it. In fact it's the first result from that vendor. Atom N2800, cedarview, is newer than Westmere by approximately a year, and yet still doesn't support SSE4.

Would be curious to know which distros this cloud operators supports. Like someone said above, RHEL already dropped `x86_64-v2` it seems, and considering they're one of the slowest moving distros out there I would assume others distros already did the same or will do soon(TM).
