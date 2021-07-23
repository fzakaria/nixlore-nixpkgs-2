From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: 2.4.39 -> 2.4.40
Date: Fri, 23 Jul 2021 19:16:19 +0000
Message-ID: <131152.c885849821@nixpkgs.nixlore.dev>
In-Reply-To: <131152@nixpkgs.nixlore.dev>
References: <131152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131152#issuecomment-885849821
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131152` at d943e6aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bedops

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-static' doesn't match anything in file 'docs/assets/reference/statistics/Makefile'
Near pkgs/applications/science/biology/bedops/default.nix:44:0:
```
   |
44 |     description = "Suite of tools for addressing questions arising in genomics studies";
   | ^
```
