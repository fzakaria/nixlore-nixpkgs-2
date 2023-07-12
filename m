From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Wed, 12 Jul 2023 13:55:31 +0000
Message-ID: <238711.c1632577492@nixpkgs.nixlore.dev>
In-Reply-To: <238711@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#issuecomment-1632577492
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many thanks for your work, @fortuneteller2k. Is there any reason why the checkbox on "aarch64-linux" is not ticked above? (that should be working right out of the box as well)

Mainly because I haven't built it with Nix at the time, but building it on `aarch64-linux` but now I have:

```
moni ♥ nix build .#contour --system aarch64-linux --max-jobs 0                                                                                              nixpkgs → contour

moni ♥ readlink result                                                                                                                                      nixpkgs → contour
/nix/store/k4v6x5z0k2345s38pv7nnfi3cbzbbbsh-contour-0.3.12.262

moni ♥ file result/bin/contour                                                                                                                              nixpkgs → contour
result/bin/contour: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/n8hgw8lja68x3zhv2ww9a7b6npbkvh21-glibc-2.37-8/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
```
