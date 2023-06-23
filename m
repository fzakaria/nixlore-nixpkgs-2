From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.containerd: fails with Exec format error
Date: Fri, 23 Jun 2023 11:56:12 +0000
Message-ID: <131964.c1604177052@nixpkgs.nixlore.dev>
In-Reply-To: <131964@nixpkgs.nixlore.dev>
References: <131964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131964#issuecomment-1604177052
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ file ./result/bin/containerd
./result/bin/containerd: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/4qp8ajjwcz5sf9hpqpccy12pc63kdi1j-glibc-aarch64-unknown-linux-gnu-2.37-8/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, Go BuildID=aw9Xk2HVx-5WbLymPaot/1AwISf3v3zx2DIoi-Qp7/I73SKKHO8XYBgK38mi0c/WWh4W4itjzgOwyDRI7mW, stripped
```
looks fixed
