From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix cross-compilation
Date: Thu, 21 Jul 2022 23:59:36 +0000
Message-ID: <182175.c1192041038@nixpkgs.nixlore.dev>
In-Reply-To: <182175@nixpkgs.nixlore.dev>
References: <182175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182175#issuecomment-1192041038
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build . -A pkgsCross.aarch64-multiplatform.gpsd` (with `guiSupport = false`) fails for me:
```checking for references to /build/ in /nix/store/3jrcmbx1ra2lrlf8p5ml8rmk92lwkxw5-gpsd-aarch64-unknown-linux-gnu-3.23.1...
moving /nix/store/3jrcmbx1ra2lrlf8p5ml8rmk92lwkxw5-gpsd-aarch64-unknown-linux-gnu-3.23.1/sbin/* to /nix/store/3jrcmbx1ra2lrlf8p5ml8rmk92lwkxw5-gpsd-aarch64-unknown-linux-gnu-3.23.1/bin
rm: missing operand
Try 'rm --help' for more information.
```
