From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsname-cni: 1.1.1 -> 1.2.0
Date: Mon, 31 May 2021 11:41:24 +0000
Message-ID: <125065.c851431495@nixpkgs.nixlore.dev>
In-Reply-To: <125065@nixpkgs.nixlore.dev>
References: <125065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125065#issuecomment-851431495
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125065` at ca2bb696 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsname-cni

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/dnsname-cni/default.nix:14:15:
```
   |
14 |   patches = [ ./hardcode-dnsmasq-path.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 125065` at ca2bb696 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsname-cni

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/dnsname-cni/default.nix:14:15:
```
   |
14 |   patches = [ ./hardcode-dnsmasq-path.patch ];
   |               ^
```
