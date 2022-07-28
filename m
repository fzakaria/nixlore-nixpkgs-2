From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages*.xmm7360-pci: unbreak for kernels > 5.14
Date: Thu, 28 Jul 2022 10:09:55 +0000
Message-ID: <148267.c1197941502@nixpkgs.nixlore.dev>
In-Reply-To: <148267@nixpkgs.nixlore.dev>
References: <148267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148267#issuecomment-1197941502
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With support for 7360 [ending up in the mainline kernel through the iosm kernel module]( https://github.com/torvalds/linux/commit/1f52d7b622854b8bd7a1be3de095ca2e1f77098e), I don't see a reason to further ship this.
