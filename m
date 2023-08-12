From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux-firmware: 20230625 -> unstable-2023-07-24"
Date: Sat, 12 Aug 2023 19:16:59 +0000
Message-ID: <247184.c1676062254@nixpkgs.nixlore.dev>
In-Reply-To: <247184@nixpkgs.nixlore.dev>
References: <247184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247184#issuecomment-1676062254
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 The bad commit is [0bc3126c9cfa0b8c761483215c25382f831a7c6f](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=0bc3126c9cfa0b8c761483215c25382f831a7c6f) - "Update AMD fam17h cpu microcode". That is indeed my CPU family (5900HX from Zen 2).

It doesn't occur every time, but once it starts occurring it won't easily stop. This means it may boot on a broken revision, but I made sure it's still broken on a bad revision every time before rebooting into whatever commit I'm bisecting.
