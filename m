From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow swap size and partition UUIDs to be specified in make-disk-image
Date: Mon, 03 May 2021 05:39:15 +0000
Message-ID: <121532.c831032112@nixpkgs.nixlore.dev>
In-Reply-To: <121532@nixpkgs.nixlore.dev>
References: <121532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121532#issuecomment-831032112
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, CFPs seem like a pretty good idea. If only as a ~~grievance~~ usecase airing board about alternatives to the old way. It's funny though, just based on how many people use make-disk-image (all of nixos-generators, for one...) - the whole situation reminds me of [this](https://xkcd.com/2347/). Like, do we keep propping up the stack of cards? Everyone uses it...

One thing I considered was just... what if we turned make-disk-image into a shim for the better way once it's out? Not great for the API cruft, but it would at least provide a deprecation path.

I'll get on the IRC eventually, need to find the right box to run my client on :stuck_out_tongue:
