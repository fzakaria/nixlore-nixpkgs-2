From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Thu, 27 Oct 2022 00:43:08 +0000
Message-ID: <196502.c1292819380@nixpkgs.nixlore.dev>
In-Reply-To: <196502@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#issuecomment-1292819380
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any chance you could adjust your PR to use the byteswap.h from gnulib?

Unfortunately gnulib doesn't seem to produce byteswap.h on darwin. It has a byteswap.in.h; maybe this is a bug. It doesn't have endian.h either.
