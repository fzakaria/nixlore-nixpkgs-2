From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn(-emu): 1.0.2-rc4 -> 1.0.2
Date: Thu, 29 Oct 2020 23:33:39 +0000
Message-ID: <102085.c719082454@nixpkgs.nixlore.dev>
In-Reply-To: <102085@nixpkgs.nixlore.dev>
References: <102085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102085#issuecomment-719082454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102085` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- pwntools (python38Packages.pwntools)
- python27Packages.pwntools
- python37Packages.pwntools

  4 packages built:

- python27Packages.unicorn
- python37Packages.unicorn
- python38Packages.unicorn
- unicorn
```
/nix/store/d61m18vxxwqshv4vik4jw3i7a9d3sflx-stdenv-darwin/setup: line 1309: patchelf: command not found
cannot build derivation '/nix/store/bgsbvql6p4p7p3kjczd0dwvb3wpz05dm-python2.7-pwntools-4.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/89kad2w5wkb1f6jf8r6m2rr22brg96ym-python3.7-pwntools-4.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q2yvfbkdp4wsnny5qnvqzwwwh8658g7w-python3.8-pwntools-4.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/czyfn65q3jzx6x0j3xfbkdzfp5w8ll91-env.drv': 3 dependencies couldn't be built
```
Thats strange.
