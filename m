From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5Packages.plasmaMobileGear: 22.11 -> 23.01.0
Date: Mon, 06 Feb 2023 02:22:53 +0000
Message-ID: <214284.c1418404516@nixpkgs.nixlore.dev>
In-Reply-To: <214284@nixpkgs.nixlore.dev>
References: <214284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214284#issuecomment-1418404516
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under which "environment" (DE, env vars, everything) are you running `kweather`?

I've seen that all those Plasma Mobile packages are *extremely* likely to act differently under some conditions, and it seems this is one of them.

When launching from `krunner` from my Plasma Mobile session, the previously non-working `kweather` works. The same build won't when launched from my terminal session, which makes arduous efforts to prevent environmental pollution by resetting most it can.

Though this is **not** a problem new from this PR. As I also verified under the same conditions that the current `kweather` package is just as broken.
