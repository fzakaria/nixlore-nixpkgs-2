From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: riscv related fixes
Date: Sat, 04 Feb 2023 17:09:29 +0000
Message-ID: <214534.c1416802559@nixpkgs.nixlore.dev>
In-Reply-To: <214534@nixpkgs.nixlore.dev>
References: <214534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214534#issuecomment-1416802559
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussion with qemu devs, it seems that the correct thing to do is indeed just not to pass `--cpu`, and let the configure script detect it based on `$CC`.

https://lore.kernel.org/qemu-devel/20230204112502.2558739-1-mjt@msgid.tls.msk.ru/T/

It seems that there is still a bit of problem with regards to cross qemu. I'll come back to it once I get that settled.
