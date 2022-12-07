From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Librecomputer CC custom build
Date: Wed, 07 Dec 2022 21:59:58 +0000
Message-ID: <200863.c1341648256@nixpkgs.nixlore.dev>
In-Reply-To: <200863@nixpkgs.nixlore.dev>
References: <200863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200863#issuecomment-1341648256
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to rephrase what was said elsewhere, you are saying that *this mainline U-Boot build* booted a fedora iso fine?

And yes. I assume nothing is bad in the U-Boot build even if the NixOS iso fails to boot. There are other reasons that could happen. You can alternatively try the SD image, which can be burned to a usb drive even, as it doesn't use GRUB.

I kinda assume any S905X, or maybe any GXL system may exhibit the same issue. I might try and test with my *La Frite* board, which is GXL too (S805X).
