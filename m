From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Jetbrains with plugins: build fix
Date: Thu, 20 Jul 2023 14:29:15 +0000
Message-ID: <244500.c1644031079@nixpkgs.nixlore.dev>
In-Reply-To: <244500@nixpkgs.nixlore.dev>
References: <244500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244500#issuecomment-1644031079
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building <https://github.com/NixOS/nixpkgs/pull/244500/commits/cc102eb91666baefab71c1cd715fa1724e751d12> I got:
```
error: output '/nix/store/0zy8scz3i3g1rjsy3l5y4fncw47xrhav-phpstorm-with-plugins-2023.1.4' is not allowed to refer to the following paths:
         /nix/store/cfww2c9vqhi86ic1796k59sh37y8qmkk-phpstorm-2023.1.4
error: 1 dependencies of derivation '/nix/store/6vw08r8qbyyphv1qkg1yp0krq5a1ab25-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/761b8pf975s6cc40y0i0msj458mgwrvq-phpstorm-with-plugins-2023.1.4_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5wlcim5djrfp7x8bbfggjxxvkkv27dim-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xmwk4xgg7293ihjlxz9rzlgssvrvip72-nixos-system-pluto-23.11.20230718.684c17c.drv' failed to build

```
