From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeInitrdNG: Strip more and remove output
Date: Sun, 01 May 2022 13:08:33 +0000
Message-ID: <171134.c1114232324@nixpkgs.nixlore.dev>
In-Reply-To: <171134@nixpkgs.nixlore.dev>
References: <171134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171134#issuecomment-1114232324
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Savings are pretty much exactly 1M (using an uncompressed initrd):
```
27300   /nix/store/a3gkhjkasr3w01ljbddb64ii7mfc076r-initrd-linux-5.15.36
25692   /nix/store/0x8raid6c84akpa3wy20y9v31j1a3j9g-initrd-linux-5.15.36
```
