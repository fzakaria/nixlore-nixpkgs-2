From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-driver fails on 32bits
Date: Mon, 04 Oct 2021 12:58:24 +0000
Message-ID: <140471.c933457061@nixpkgs.nixlore.dev>
In-Reply-To: <140471@nixpkgs.nixlore.dev>
References: <140471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140471#issuecomment-933457061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick look what other distros do and found this helpful Debian patch (https://salsa.debian.org/multimedia-team/intel-media-driver-non-free/-/blob/master/debian/patches/0002-Remove-settings-based-on-ARCH.patch) at least fixes ``cc1plus: sorry, unimplemented: 64-bit mode not compiled in``. There are still some other compile errors that need fixing.

Edit1: and with https://github.com/intel/media-driver/issues/356 it compiles 🎉
