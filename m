From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: failed to load iris driver due to glibc
Date: Tue, 14 Feb 2023 20:40:37 +0000
Message-ID: <216361.c1430346302@nixpkgs.nixlore.dev>
In-Reply-To: <216361@nixpkgs.nixlore.dev>
References: <216361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1430346302
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hm, the `/nix/store/yvcnhajqbwcq35vpnsm1waw557dxcn5v-llvm-15.0.7-lib/lib/libLLVM-15.so` -> `/nix/store/qbgfsaviwqi2p6jr7an1g2754sv3xqhn-gcc-11.3.0-lib/lib/libstdc++.so.6` case seems a bit concerning - could potentially be a new/additional issue/regression (I didn't look into it though).~~
Nvm, seems like we already hit this case (with different versions) in the past: https://github.com/NixOS/nixpkgs/issues/95806#issuecomment-677387382

Seems like yet another instance of https://github.com/NixOS/nixpkgs/issues/95808.
