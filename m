From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix linking login and swap tools to bin output
Date: Sun, 16 Jul 2023 14:43:34 +0000
Message-ID: <242647.c1637110708@nixpkgs.nixlore.dev>
In-Reply-To: <242647@nixpkgs.nixlore.dev>
References: <242647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242647#issuecomment-1637110708
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with the latest `nixpkgs-unstable` (from today). I used `disko` to set up/configure ZFS and have `boot.kernelPackages` set to `pkgs.zfs.latestCompatibleLinuxPackages`.

```
error: output '/nix/store/ibzgyvbn19ddwf40j49rsqxcyiy7bxzp-extra-utils' is not allowed to refer to the following paths:
         /nix/store/qhvwgvvm60s6df4samryixrrzblrlnha-util-linux-2.39-mount
```
