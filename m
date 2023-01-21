From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Bootstrap on RISC-V using gccgo
Date: Sat, 21 Jan 2023 04:32:02 +0000
Message-ID: <211717.c1399175778@nixpkgs.nixlore.dev>
In-Reply-To: <211717@nixpkgs.nixlore.dev>
References: <211717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211717#issuecomment-1399175778
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, seems to work well with 1.18 and 1.19, but 1.20 fails with:

```
Building Go cmd/dist using /nix/store/22hk540l1ajwlad2zn9jd3d77n7cij92-gccgo-wrapper-11.3.0. (go1.16.5 gccgo (GCC) 11.3.0 linux/riscv64)
found packages main (build.go) and building_Go_requires_Go_1_17_13_or_later (notgo117.go) in /build/go/src/cmd/dist
```

Let me update this PR to use gccgo. The previous iteration is saved [here](https://github.com/zhaofengli/nixpkgs/tree/go-riscv64-old).
