From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Remove CONFIG_BLK_DEV_RAM=y (remove /dev/ram* devices)
Date: Sun, 18 Apr 2021 20:32:04 +0000
Message-ID: <119770.c822056358@nixpkgs.nixlore.dev>
In-Reply-To: <119770@nixpkgs.nixlore.dev>
References: <119770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119770#issuecomment-822056358
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the history to see why this was introduced:

 - https://github.com/NixOS/nixpkgs/pull/24229
 - https://github.com/NixOS/nixpkgs/commit/7099e8da8346765b2add777b7c4e6b46355ee8e7

I don't know if it is still right. I'm not even sure how to *test* under the conditions @abbradar tested. I observe on my AArch64 ARM devices that there are initrd files, and they're just like on my x86_64 laptop. Might be a distinction in armv6 or armv7, but I still doubt. IIRC the tooling to build the images is entirely shared.
