From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Sun, 20 Dec 2020 15:04:54 +0000
Message-ID: <92229.c748619370@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#issuecomment-748619370
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave the patching issue some more thought. I think a sane thing to do would be to wrap fish to put `coreutils` and friends in `PATH`, but make the list easily configurable (say as an argument given to the fish derivation / package).
Would that be acceptable to you @cole-h ?
