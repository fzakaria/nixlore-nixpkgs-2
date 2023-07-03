From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Mon, 03 Jul 2023 20:39:10 +0000
Message-ID: <213453.c1619127164@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1619127164
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs Confirming #241208 fixes the issue. Tested with both `armv7l-linux` and `aarch64-linux` on real hardware and with QEMU on x86_64.
