From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Wed, 01 Feb 2023 05:54:22 +0000
Message-ID: <207552.c1411505259@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1411505259
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cidkidnix - Wow. I could not find *anything* about this issue in upstream discussions or anywhere else. Glad to know I'm not the only one with this is affecting. Flipping the PSU after shutdown seems to have fixed it, so you saved me quite a bit of time trying to debug what the problem was.

As far as other PSU-related issues are concerned, I also found out that you should *not* be using the normal daisy-chained PCIe cables for high-wattage graphics cards. Use separate cables going to separate PSU rails for each 8-pin PCIe connector on your card :upside_down_face:
