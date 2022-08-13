From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreboot-toolchain missing pkgconfig and ncurses
Date: Sat, 13 Aug 2022 06:09:44 +0000
Message-ID: <186344.c1213795902@nixpkgs.nixlore.dev>
In-Reply-To: <186344@nixpkgs.nixlore.dev>
References: <186344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186344#issuecomment-1213795902
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are not meant to be shipped with the toolchain package. The toolchain package just contains the output of util/crossgcc, which is the minimum requirement to compile coreboot itself.

Also, I don't recommend using the 64-bit toolchain except you know what you are doing. 64-bit support in coreboot is experimental. I recommend using i386.
