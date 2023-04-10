From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 10 Apr 2023 15:40:01 +0000
Message-ID: <209870.c1501968307@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1501968307
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option might be to delete `include-fixed/bits/statx.h` . We already to do it for some of those in `pkgs/development/compilers/gcc/builder.sh:    rm -rfv $out/lib/gcc/*/*/include-fixed/{root,linux,sys/mount.h}`.
