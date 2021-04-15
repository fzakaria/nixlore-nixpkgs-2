From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages*: fix paths to libcxx-0001-musl-hacks.patch
Date: Thu, 15 Apr 2021 10:50:59 +0000
Message-ID: <119527.c820329259@nixpkgs.nixlore.dev>
In-Reply-To: <119527@nixpkgs.nixlore.dev>
References: <119527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119527#issuecomment-820329259
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[lukegb@whitby:~/nixpkgs-pr119527]$ git rev-parse HEAD
72df2ba9b168eef0c4b9120d6ae5b630930dbc60
[lukegb@whitby:~/nixpkgs-pr119527]$ echo nix-build . -A\ pkgsMusl.llvmPackages_{7,8,9,10,11,12}.libcxx{abi,} | sh
/nix/store/1m8cscg7pxk1srylw0gd060wzvyry3f8-libc++abi-7.1.0
/nix/store/dz905mn37jp2iv59ia12xzjkkds4gl9p-libc++-7.1.0
/nix/store/j0cqvbck1indj6aibpzc7hkqj3h2vgr1-libc++abi-8.0.1
/nix/store/zys51pprc07dyw5kaqlhn70lsjjqzffa-libc++-8.0.1
/nix/store/1mhixfdg8f2197xl87i0fr9nn6wir6ks-libc++abi-9.0.1
/nix/store/pnxnh3z3skgm7mppk04hzzanp4q6xk0x-libc++-9.0.1
/nix/store/9y5chish09aqdfpil1a1xs6qy7b49vd0-libc++abi-10.0.1
/nix/store/a2g4qjnns0991kbn29fkvpgvwpcs2ikr-libc++-10.0.1
/nix/store/4r69nddbvf2w0785iqiys1yclpxzg5ad-libc++abi-11.1.0
/nix/store/7s3pyvli3qb7bqmr9g1rnaizbz6qpjsq-libc++-11.1.0
/nix/store/g6kg414kva4xilvxap8nr41f4737j1jp-libc++abi-12.0.0-rc5
/nix/store/amn2f0kqip4hisf8nj7b9m4qm29bk47y-libc++-12.0.0-rc5
```

Nice!
