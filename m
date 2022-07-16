From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydantic: fix cross compile
Date: Sat, 16 Jul 2022 15:18:54 +0000
Message-ID: <181311.c1186217052@nixpkgs.nixlore.dev>
In-Reply-To: <181311@nixpkgs.nixlore.dev>
References: <181311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181311#issuecomment-1186217052
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me!

Verified with:
```sh
> nix build github:squalus/nixpkgs/pydantic#pkgsCross.aarch64-multiplatform.python3Packages.pydantic --print-out-paths
/nix/store/qllpbcp2ljdx81viv2h5f4dr7d4wxs3k-python3.10-pydantic-1.9.0-aarch64-unknown-linux-gnu
```
