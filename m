From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Tue, 07 Mar 2023 14:06:56 +0000
Message-ID: <216531.c1458235287@nixpkgs.nixlore.dev>
In-Reply-To: <216531@nixpkgs.nixlore.dev>
References: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531#issuecomment-1458235287
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this regressed on aarch64-linux on staging-next, which will turn into a channel blocker unless fixed.

https://hydra.nixos.org/build/211742721
https://hydra.nixos.org/build/211742732

```
/nix/store/40ic8f7lwjdrrllx2m08nd8xy0dmmafs-nftables-1.0.6/bin/nft: symbol lookup error: /nix/store/a5jx2bxmv7xy00vb1y02i3i0l0590008-lkl-2022-08-08-lib/lib/liblkl-hijack.so: undefined symbol: __aarch64_ldadd4_sync
```
