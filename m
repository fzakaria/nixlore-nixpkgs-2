From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-store --optimize` and `nixos-rebuild switch` fail with missing `mobile-broadband-provider-info`
Date: Thu, 06 Jan 2022 03:56:04 +0000
Message-ID: <153532.c1006264906@nixpkgs.nixlore.dev>
In-Reply-To: <153532@nixpkgs.nixlore.dev>
References: <153532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153532#issuecomment-1006264906
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try
```
nix-store --verify-path /nix/store/647cb96gp8mvbbrqpdnzqqxpqgz5lmrr-mobile-broadband-provider-info-20210805
nix-store --repair-path /nix/store/647cb96gp8mvbbrqpdnzqqxpqgz5lmrr-mobile-broadband-provider-info-20210805
```
