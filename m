From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.28.0 -> 2.28.1
Date: Sat, 03 Dec 2022 11:53:55 +0000
Message-ID: <204184.c1336143426@nixpkgs.nixlore.dev>
In-Reply-To: <204184@nixpkgs.nixlore.dev>
References: <204184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204184#issuecomment-1336143426
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia` fails to build with this (x86_64 nixos):

```
Test Failed at /build/julia-1.8.3/usr/share/julia/stdlib/v1.8/MbedTLS_jll/test/runtests.jl:9
       >   Expression: vn == v"2.28.0"
       >    Evaluated: v"2.28.1" == v"2.28.0"
```
