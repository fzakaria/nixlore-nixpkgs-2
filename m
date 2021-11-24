From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Wed, 24 Nov 2021 22:06:32 +0000
Message-ID: <145506.c978316574@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-978316574
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 it's entirely possible *just* memtester is not enough load.

For the *assumedly* similar issue I had with the Helios64, it required *other load* in addition to cause issues. E.g. ZFS scrub was a surefire way to cause issues. CPU load seemed enough, e.g. evaluating the NixOS system.

Load was assumed to be a factor as *reducing the CPU speed* and *locking cpu frequency scaling* helped (but never fixed) the issues.
