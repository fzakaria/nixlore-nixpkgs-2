From: "faulesocke" <faulesocke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 20:36:48 +0000
Message-ID: <122449.c837299982@nixpkgs.nixlore.dev>
In-Reply-To: <122449@nixpkgs.nixlore.dev>
References: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449#issuecomment-837299982
X-GitHub-Login: faulesocke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now I am certain, that this is **not** a bug in nixpkgs/nixos. If you feel like we should treat this as a missing feature, feel free to leave this issue open but if you think that this should be fixed/implemented within `grub-install`, please close.

My personal oppinion: I actually was expecting nixos to already modify the grub image's early configuration script and only noticed during debugging that you are actually just calling `grub-install` from a gigantic perl script.

I feel that we should at least try to implement our own early configuration, because (as pointed out above) this gives us more flexibility.
