From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix aarch64 build
Date: Fri, 12 Mar 2021 14:36:01 +0000
Message-ID: <116032.c797528658@nixpkgs.nixlore.dev>
In-Reply-To: <116032@nixpkgs.nixlore.dev>
References: <116032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116032#issuecomment-797528658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that an unrelated build failure?
> 
> nix-build -A pkgsCross.aarch64-multiplatform.nix -A pkgsCross.aarch64-multiplatform.nixUnstable
> 
> ```
>   LD     /nix/store/5wajipic9r5nyis3imia7gz8xm71cczp-nix-2.4pre20210308_1c0e3e4-aarch64-unknown-linux-gnu/lib/libnixexpr.so
>   LD     src/libcmd/libnixcmd.so
>   LD     /nix/store/5wajipic9r5nyis3imia7gz8xm71cczp-nix-2.4pre20210308_1c0e3e4-aarch64-unknown-linux-gnu/lib/libnixcmd.so
>   LD     src/nix/nix
>   LD     /nix/store/5wajipic9r5nyis3imia7gz8xm71cczp-nix-2.4pre20210308_1c0e3e4-aarch64-unknown-linux-gnu/bin/nix
>   GEN    doc/manual/conf-file.json
> /nix/store/5wajipic9r5nyis3imia7gz8xm71cczp-nix-2.4pre20210308_1c0e3e4-aarch64-unknown-linux-gnu/bin/nix: line 1: syntax error: unexpected "|"
> make: *** [doc/manual/local.mk:61: doc/manual/conf-file.json] Error 2
> ```

I think so
