From: "cessen" <cessen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunar segfault after a background process finishes
Date: Fri, 09 Dec 2022 05:21:30 +0000
Message-ID: <170167.c1343867400@nixpkgs.nixlore.dev>
In-Reply-To: <170167@nixpkgs.nixlore.dev>
References: <170167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170167#issuecomment-1343867400
X-GitHub-Login: cessen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this as well.

If a file operation causes a progress pop-up, then after the operation (successfully, thankfully) completes, Thunar segfaults.  This at least includes file copies and moves, both locally and over e.g. ssh connections.  If the files are small, however, no crash--presumably because there's no progress pop-up.

Additionally, I'm encountering this on two separate systems, both of which are x86-64 but are otherwise pretty different hardware-wise (one of them is intel, the other AMD, one has onboard intel graphics, the other an nvidia card, etc.).  However, they both have pretty much the same NixOS config, aside from accommodations for hardware differences.  I'm running X11 with AwesomeWM on both.

I've also been running into this for at least the last three stable releases of NixOS (on both computer systems): 21.11, 22.05, and the recently released 22.11.
