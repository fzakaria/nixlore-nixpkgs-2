From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zenity (cross-compilation to aarch64-linux)
Date: Thu, 29 Jun 2023 17:17:57 +0000
Message-ID: <238440.c1613557164@nixpkgs.nixlore.dev>
In-Reply-To: <238440@nixpkgs.nixlore.dev>
References: <238440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238440#issuecomment-1613557164
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my research show that it pull  graphene into the build from wrong (builder) architecture
```
[avn@bulldozer:pts/2]~/work/unikie/nixpkgs (git)-[ghaf-23.05]-% file -s  /nix/store/pjrr6cbpf3pjd1jnmn797x8n7c2l94aa-graphene-1.10.8/lib/libgraphene-1.0.so.0.1000.8 
/nix/store/pjrr6cbpf3pjd1jnmn797x8n7c2l94aa-graphene-1.10.8/lib/libgraphene-1.0.so.0.1000.8: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```
But have no idea how it happens
