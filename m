From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Sun, 25 Apr 2021 06:09:26 +0000
Message-ID: <106574.c826264659@nixpkgs.nixlore.dev>
In-Reply-To: <106574@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#issuecomment-826264659
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Hmmmm. I like this idea. :-)

So, one setup I've been successfully running with (after using the local/system/user mounts for a while)... instead of a separate boot pool and root pool, I've been just using an ESP, swap, and zpool, in that order. GRUB boot on MBR drives (e.g. Amazon, prgmr, etc) is achieved by using a hybrid MBR and storing the kernel in the ESP, so a boot pool ends up not being necessary.
