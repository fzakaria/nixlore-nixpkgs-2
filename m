From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Thu, 01 Sep 2022 06:33:40 +0000
Message-ID: <113976.c1233807946@nixpkgs.nixlore.dev>
In-Reply-To: <113976@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#issuecomment-1233807946
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having to enable developer mode works but is quite inconvenient. I veto against this approach. If the upstream project provides a (signed) crx3 file, it would work out of the box without having to toggle any settings in the browser. browserpass does this and I'm maintaining it in my overlay, see https://github.com/michaeladler/nur-packages/tree/master/pkgs/chromium-browserpass. Extensions like that could be added to nixpkgs I guess. Arch Linux [does it too](https://github.com/archlinux/svntogit-community/blob/packages/browserpass-chromium/trunk/PKGBUILD).
