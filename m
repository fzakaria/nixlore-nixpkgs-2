From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Mon, 10 Feb 2025 01:22:24 +0000
Message-ID: <253751.c2646726556@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-2646726556
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on `nixos-24.11` on WSL2

The error here was,

> ERROR: Clock skew detected. File /build/source/b 2e568769ad/../test cases/common/273 both libraries/meson.build has a time stamp 0.2770s in the future.

This is not an issue in the distribution packaging. Basically everyone packages meson for python 3.12 just fine, your system clock issues aren't an issue with meson's 3.12 support.
