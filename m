From: "BK1603" <BK1603@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_5_7: added ext4 swap fix patch to the kernel
Date: Mon, 12 Oct 2020 09:42:27 +0000
Message-ID: <99915.c707009127@nixpkgs.nixlore.dev>
In-Reply-To: <99915@nixpkgs.nixlore.dev>
References: <99915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99915#issuecomment-707009127
X-GitHub-Login: BK1603
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There exists [this bug](https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1894910), but I don't know if the same patch would fix it.

**EDIT:** I think this has been fixed in the kernel itself? [Here](https://code.launchpad.net/~raharper/curtin/+git/curtin/+merge/390491) is the merge request. Also I see no other reports for this bug. The 5.7 was reported a lot more times and at a lot of places, (say the arch forums apart from the ubuntu bugs and the kernel mailing list.)

**EDIT2:** Just updated to 5.8 and allocating a swapfile using `fallocate` and using it for swap works.
