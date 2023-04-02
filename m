From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 02 Apr 2023 07:31:31 +0000
Message-ID: <209870.c1493254663@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1493254663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regeneration of bootstrap tools still seems to be missing something, perhaps something easy really.
```
$ nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.test
[...]
> ./patchelf: error while loading shared libraries: /nix/store/d2m14pfyc5xqgxw95dzharzp378ql3vi-bootstrap-tools/lib/libgcc_s.so.1: invalid ELF header
```
