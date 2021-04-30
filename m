From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Fri, 30 Apr 2021 22:29:28 +0000
Message-ID: <120965.c830434465@nixpkgs.nixlore.dev>
In-Reply-To: <120965@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#issuecomment-830434465
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to add packages to the container, I see most of them being rebuilt and some fail with odd errors

Does anyone know if this is in any way related to the container profile?

```
error: builder for '/nix/store/qyfvscign772q8xjk5vmrcviz1mbfcjc-gtk+3-3.24.27.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency xkbcommon found: YES 1.2.1
       > Run-time dependency iso-codes found: YES 4.6.0
       > Run-time dependency tracker-sparql-3.0 found: YES 3.0.3
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency cairo-xlib found: NO (tried pkgconfig)
       >
       > meson.build:521:97: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig
       >
       > A full log can be found at /build/gtk+-3.24.27/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/qyfvscign772q8xjk5vmrcviz1mbfcjc-gtk+3-3.24.27.drv'.
error: 1 dependencies of derivation '/nix/store/3pc1q2h65j126nm6mllkn0l133nyngmh-stoken-0.92.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qqzgvqx4wdfqjc2n73902q3k6dc21arv-openconnect-8.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/63faz5p4nh8qdiw2fxglc5zq6pp89bg9-NetworkManager-openconnect-1.2.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j2c4qzmiqyysl3j5gxzs2jrajjsxjbq0-fix-paths.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gw9p3zk32bflkqvbnmvhj7issa22cwvp-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9nicjjjyn2yz24dwpi9bd2q4yik5yvfr-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j7d6pdl625zjrqb7fx32mayyirkpbq45-nixos-system-helium-21.05.20210430.ff9e292.drv' failed to build
```
