From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: 1.2.1 -> 1.2.4
Date: Thu, 10 Jun 2021 09:41:25 +0000
Message-ID: <126413.c858474294@nixpkgs.nixlore.dev>
In-Reply-To: <126413@nixpkgs.nixlore.dev>
References: <126413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126413#issuecomment-858474294
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crt1.o being part of libc, could it be just a matter of
```
            # The path to the Libc binaries such as `crti.o'.
            libc_libdir="$(< "${!curBintools}/nix-support/orig-libc")/lib"
```
