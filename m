From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Fri, 10 Sep 2021 19:28:30 +0000
Message-ID: <137186.c917156817@nixpkgs.nixlore.dev>
In-Reply-To: <137186@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#issuecomment-917156817
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I couldn't get those to work.
I tried removing all reference to the (patched or not) package.json and still get the same errors
```
checking Nixpkgs on x86_64-linux
error: while querying the derivation named 'lemmy-ui':
while evaluating the attribute 'text' of the derivation 'lemmy-ui' at /nix/store/p7wz7ir0xgfyk13dnx5z73qq7d65jwwi-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'configurePhase' of the derivation 'lemmy-ui-0.12.2' at /nix/store/p7wz7ir0xgfyk13dnx5z73qq7d65jwwi-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating 'importJSON' at /nix/store/p7wz7ir0xgfyk13dnx5z73qq7d65jwwi-source/lib/trivial.nix:281:16, called from /nix/store/p7wz7ir0xgfyk13dnx5z73qq7d65jwwi-source/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:240:17:
**cannot read '/nix/store/gfhmwck4xr0pq13f0n7b8wrnrhhmyy4v-source/package.json', since path '/nix/store/52pc7ff67rvpd84iazhbr4cwd7jhrxif-source.drv' is not valid, at /nix/store/p7wz7ir0xgfyk13dnx5z73qq7d65jwwi-source/lib/trivial.nix:282:24**
```

Even tho `/nix/store/gfhmwck4xr0pq13f0n7b8wrnrhhmyy4v-source/package.json` is there, and `/nix/store/52pc7ff67rvpd84iazhbr4cwd7jhrxif-source.drv` also exists
