From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable: cannot build Libreoffice due to a missing package
Date: Fri, 27 Jan 2023 10:33:21 +0000
Message-ID: <212937.c1406313641@nixpkgs.nixlore.dev>
In-Reply-To: <212937@nixpkgs.nixlore.dev>
References: <212937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212937#issuecomment-1406313641
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails the same way with libreoffice-still and libreoffice-fresh
```
error: builder for '/nix/store/gr8vnr6avsfrlhss1an6j5jzwvnx646k-libreoffice-7.4.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (mdds-2.0 >= 2.0.0) were not met:
       >
       > No package 'mdds-2.0' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MDDS_CFLAGS
       > and MDDS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/gr8vnr6avsfrlhss1an6j5jzwvnx646k-libreoffice-7.4.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/h4fmw5n49z1k3vfcz7qd94gaf7q6lpf1-libreoffice-7.4.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2705iaxl5ap2pld9xdlr8sdfsi2z3pwp-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/43116c5hschg07idnn4kyqi3fdi2q3b3-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9acg0cwgi20khnpsnvsafacmcfn99v1g-nixos-system-BigPC-23.05.20230125.9b97ad7.drv' failed to build
```
