From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Sat, 29 Apr 2023 12:57:19 +0000
Message-ID: <227560.c1528782164@nixpkgs.nixlore.dev>
In-Reply-To: <227560@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#issuecomment-1528782164
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The running linux kernel is still 4.19

The [binary compatibility with the old world](https://wiki.gentoo.org/wiki/Project:LoongArch#Binary_compatibility_with_other_distros) is indeed not guaranteed.

> By the ways, is it anyway to rebuild the program when the nixpkgs has changed?

It is not possible to avoid rebuilding the world if stdenv is affected in a non-trivial way. You will experience this from time to time if you continue to bootstrap a native loongarch64-linux stdenv.
