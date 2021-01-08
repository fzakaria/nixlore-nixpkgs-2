From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Fri, 08 Jan 2021 08:49:21 +0000
Message-ID: <106031.r564083351@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#pullrequestreview-564083351
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

All in all, I am **against** changing the default here. Those two general broad changes

 - the opaque "raspberry pi firmware" partition concept (as much as I hate it)
 - ext4 as the default

What I would be for is figuring out a strategy to allow the user to **choose** a filesystem they desire. Or totally review the user story on ARM *from scratch*, rather than going one step back, and one step to the side.

 * * *

Though, with that said, I think I like the approach for the partition expansion, which is totally independent from the filesytem expansion. Might need a good review, which I haven't done. I'd like to see a PR for that change in isolation if not asking too much.
