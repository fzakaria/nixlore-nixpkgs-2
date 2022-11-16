From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero installs x86_64 binaries on aarch64
Date: Wed, 16 Nov 2022 20:36:03 +0000
Message-ID: <201454.c1317636716@nixpkgs.nixlore.dev>
In-Reply-To: <201454@nixpkgs.nixlore.dev>
References: <201454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201454#issuecomment-1317636716
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, looks like the `src` in the derivation is fetching the x86_64 source, regardless of architecture. I'm not so sure Zotero has official builds for aarch64-linux, but you can use AUR's [PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=zotero) and Zotero's [build instructions](https://www.zotero.org/support/dev/client_coding/building_the_standalone_client).

Unfortunately I no longer have access to a Linux machine with a desktop environment, so I'm not really able to test this out.

Also related: #145438
