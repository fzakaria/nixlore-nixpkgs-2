From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu-2.1.2: build failure on aarch64-darwin, curses.h not found
Date: Tue, 08 Nov 2022 23:24:25 +0000
Message-ID: <200273.c1307971584@nixpkgs.nixlore.dev>
In-Reply-To: <200273@nixpkgs.nixlore.dev>
References: <200273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200273#issuecomment-1307971584
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on macOS 12, zig is still building fine for me. It is only the ncdu build which is failing then. But yeah, it is not in the binary cache and I had to build it locally myself.

Currently trying to bisect the failure, because ncdu-2.1.2 had already been built succesfully once.
