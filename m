From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeBinaryWrapper: add -Wno-overlength-strings
Date: Fri, 06 May 2022 14:22:58 +0000
Message-ID: <171819.c1119678836@nixpkgs.nixlore.dev>
In-Reply-To: <171819@nixpkgs.nixlore.dev>
References: <171819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171819#issuecomment-1119678836
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're using `stdenv.cc`, i.e. wrapped compiler, so that's why it reacts to stuff like `$NIX_CFLAGS_COMPILE`.

EDIT: this is visible in `pkgs/top-level/all-packages.nix` on `makeBinaryWrapper`.
