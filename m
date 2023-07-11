From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Tue, 11 Jul 2023 19:18:46 +0000
Message-ID: <238101.c1631383150@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1631383150
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the `networkmanager` seems to be a dead end, and was a fix to `libgudev 238`, by pulling in `libnm.so` that i found on ArchLinux Bug tracker: https://bugs.archlinux.org/task/79006

But nixpkgs is currently on `237` so it likely doesn't do much.
