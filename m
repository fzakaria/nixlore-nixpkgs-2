From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: fix 1.5.0 tests on darwin
Date: Sat, 24 Jul 2021 02:59:41 +0000
Message-ID: <131289.c885990703@nixpkgs.nixlore.dev>
In-Reply-To: <131289@nixpkgs.nixlore.dev>
References: <131289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131289#issuecomment-885990703
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, now I'm pretty confused because I can already see the needed fixes in staging-next:

https://github.com/NixOS/nixpkgs/pull/127616

Looking at https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/tools/compression/zstd/playtests-darwin.patch I don't see them in 21.05, but 21.05 is still on 1.4.9.

I am super confused... apparently something is very funky with my setup O_O
