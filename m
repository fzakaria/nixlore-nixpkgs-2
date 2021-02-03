From: "lechner" <lechner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Wed, 03 Feb 2021 16:13:49 +0000
Message-ID: <111687.c772627858@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-772627858
X-GitHub-Login: lechner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mcmtroffaes ,

> I don't see an easy way to break the cycle with 4.6.0...

Do you need the script `wolfssl-config`? Debian does not ship it. I think it mostly replaces `pkg-config` when that is not available.

> A less trivial issue I found is that `--enable-distro` precludes installation of the `wolfssl/options.h` header...

I don't seem to have that issue in Debian ([file list](https://packages.debian.org/sid/amd64/libwolfssl-dev/filelist)). Can you please point to a specific place (or logic) in the `autoconf` files?

Kind regards,
Felix Lechner
