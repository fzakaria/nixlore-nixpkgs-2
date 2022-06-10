From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] libusb1: 1.0.25 -> 1.0.26
Date: Fri, 10 Jun 2022 08:42:06 +0000
Message-ID: <177097.c1152124170@nixpkgs.nixlore.dev>
In-Reply-To: <177097@nixpkgs.nixlore.dev>
References: <177097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177097#issuecomment-1152124170
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built on x86_64-linux.

```console
$ nix-build -E 'with import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/pull/177097/head.tar.gz") {}; libusb1'
/nix/store/rp3rpscdihplia1cd9lzj7ilsr1vcgbc-libusb-1.0.26
```
