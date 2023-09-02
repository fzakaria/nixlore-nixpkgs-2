From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: patches: reorganize and simplify
Date: Sat, 02 Sep 2023 01:30:49 +0000
Message-ID: <250496.c1703632750@nixpkgs.nixlore.dev>
In-Reply-To: <250496@nixpkgs.nixlore.dev>
References: <250496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250496#issuecomment-1703632750
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked locally and 
```
     32 x86_64-darwin
    810 x86_64-linux
```

it's stuff like this

```
/nix/store/x3jz2vngdn4777kghgffnb6czal6lyrg-gcc-9.5.0.drv:{info,lib,man,out}
The set of input source names do not match:
  + gfortran-driving.patch
  + no-sys-dirs-riscv-gcc9.patch
  + ppc-musl.patch
```

```
/nix/store/8zrmfp1zvm0l6a60648rk6l0x68ii7fl-gcc-10.5.0.drv:{info,lib,man,out}
The set of input source names do not match:
  + gfortran-driving.patch
  + ppc-musl.patch
```
