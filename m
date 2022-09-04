From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Sun, 04 Sep 2022 21:43:35 +0000
Message-ID: <185297.c1236420467@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1236420467
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it's something called `dawin.cctools` (found in `pkgs/stdenv/darwin/make-bootstrap-tools.nix`). https://opensource.apple.com/source/cctools/. Has no support for `-B` option in latest version either. No easy workaround it seems. `binutils` will need to adapt.
