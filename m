From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.40 -> 2.41
Date: Wed, 02 Aug 2023 14:44:40 +0000
Message-ID: <246797.c1662345385@nixpkgs.nixlore.dev>
In-Reply-To: <246797@nixpkgs.nixlore.dev>
References: <246797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246797#issuecomment-1662345385
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a draft PR as it has a few known problems:

- [ ] `ffmpeg` needs an assembly tweak: https://github.com/NixOS/nixpkgs/pull/246630
- [ ] `pkgsCross.mips64-linux-gnuabi64.stdenv` fails to apply patches:

      applying patch /nix/store/ydc99rr8wayfylb61l3jgx1yqh7n6236-mips64-default-n64.patch
      patching file bfd/config.bfd
      Hunk #1 FAILED at 927.
