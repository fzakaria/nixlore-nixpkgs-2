From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_magma:_2.5.4_=E2=86=92_2.6.2?=
Date: Thu, 21 Apr 2022 04:47:29 +0000
Message-ID: <169520.c1104704134@nixpkgs.nixlore.dev>
In-Reply-To: <169520@nixpkgs.nixlore.dev>
References: <169520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169520#issuecomment-1104704134
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed working, magma_config.h was missing with the custom installPhase and is present with the default one.

```
 ~/D/O/n/main   update-magma  NIXPKGS_ALLOW_UNFREE=1 nix-build -A magma
/nix/store/xaqsmhgkmfpgb5a0vj2d809fkygfw6wy-magma-2.6.2
 ~/D/O/n/main   update-magma  tree /nix/store/xaqsmhgkmfpgb5a0vj2d809fkygfw6wy-magma-2.6.2
/nix/store/xaqsmhgkmfpgb5a0vj2d809fkygfw6wy-magma-2.6.2
├── include
[..]
│   ├── magma_config.h
[..]
```
