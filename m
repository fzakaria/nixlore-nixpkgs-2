From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unit: 1.29.1 -> 1.30.0
Date: Sat, 13 May 2023 13:37:38 +0000
Message-ID: <231629.r1425400628@nixpkgs.nixlore.dev>
In-Reply-To: <231629@nixpkgs.nixlore.dev>
References: <231629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231629#pullrequestreview-1425400628
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails to build for me:
```
        /nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/lib/unit/modules/
install -d /nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/lib/unit/modules
install -p build/lib/unit/modules/php81.unit.so \
        /nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/lib/unit/modules/
install -d /nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/lib/unit/modules
install -p build/lib/unit/modules/perl536.unit.so \
        /nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/lib/unit/modules/
install -d /nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/lib/unit/modules
install -p build/lib/unit/modules/ruby31.unit.so \
        /nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/lib/unit/modules/
rmdir: failed to remove '/nix/store/skr7af4dd35ysk95pic756nc3s6kmazw-unit-1.30.0/state': No such file or directory
/nix/store/smcpmkfc7bx90ry7wmr6nckg83anjj0k-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
```
