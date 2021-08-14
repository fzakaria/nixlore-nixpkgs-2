From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig-proxy: 6.4.0 -> 6.14.0
Date: Sat, 14 Aug 2021 11:16:09 +0000
Message-ID: <133885.c898881076@nixpkgs.nixlore.dev>
In-Reply-To: <133885@nixpkgs.nixlore.dev>
References: <133885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133885#issuecomment-898881076
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133885` at 97e46129 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xmrig-proxy

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'uuid.a' doesn't match anything in file 'CMakeLists.txt'
Near pkgs/applications/misc/xmrig/proxy.nix:29:0:
```
   |
29 |     description = "Monero (XMR) Stratum protocol proxy";
   | ^
```
- warning: unused-argument

Unused argument: `donateLevel`.
Near pkgs/applications/misc/xmrig/proxy.nix:2:3:
```
  |
2 | , donateLevel ? 0
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/xmrig/proxy.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
