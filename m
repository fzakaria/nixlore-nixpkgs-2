From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: make reproducible
Date: Sun, 01 Nov 2020 20:26:02 +0000
Message-ID: <102156.c720146350@nixpkgs.nixlore.dev>
In-Reply-To: <102156@nixpkgs.nixlore.dev>
References: <102156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102156#issuecomment-720146350
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log:

```
builder for '/nix/store/kp7rvh60gki5850a0q65yggg8k6mqb42-nss-3.57.drv' failed with exit code 1; last 10 log lines:
  shrinking RPATHs of ELF executables and libraries in /nix/store/31d3a37mhgi3mvwmk7455rzpd9yfj1gq-nss-3.57-dev
  strip is /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/strip
  stripping (with command strip and flags -S) in /nix/store/31d3a37mhgi3mvwmk7455rzpd9yfj1gq-nss-3.57-dev/lib
  patching script interpreter paths in /nix/store/31d3a37mhgi3mvwmk7455rzpd9yfj1gq-nss-3.57-dev
  checking for references to /build/ in /nix/store/31d3a37mhgi3mvwmk7455rzpd9yfj1gq-nss-3.57-dev...
  find: '/nix/store/nv8ki9vpj2x6n4wsf6a0jpwcwvi7gpwl-nss-3.57-tools': No such file or directory
  strip is /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/strip
  moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
  Generate a DSA key pair ...
  /nix/store/209pnrqmwdf49ybrkk3j64zbi3kvq7nj-nss-3.57/lib/lib.so: -5950: File not found

```
