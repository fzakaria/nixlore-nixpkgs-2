From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcrypt.so.1: support newer hash types via libxcrypt
Date: Tue, 22 Feb 2022 17:45:16 +0000
Message-ID: <112371.c1048053366@nixpkgs.nixlore.dev>
In-Reply-To: <112371@nixpkgs.nixlore.dev>
References: <112371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112371#issuecomment-1048053366
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb @lourkeur Anyone still working on this? Does everyone agree with the steps mentioned in the action plan?

>  Add a flag withLibcrypt (defaults to true) to glibc package that disables building and installing libcrypt.so.1 and crypt.h if set to false.

This is probably just `--disable-crypt` in `configureFlags` within glibc's common.nix.
