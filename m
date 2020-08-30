From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Sun, 30 Aug 2020 10:40:11 +0000
Message-ID: <96479.c683404359@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683404359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     There's a circular dependency to systemd via cryptsetup and lvm2
>     (systemd -> cryptsetup -> lvm2 -> udev=systemd).

There are many other circular dependencies in NixOS (known issue for all distros, see [discussion](https://discourse.nixos.org/t/guix-reduces-bootstrap-seed-by-50/4304)). Perhaps would it be possible to address it the same way we address `autoconf` dependency in `autoconf` and alike?
