From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-manager: 3.1.0 -> 3.2.0
Date: Thu, 22 Apr 2021 21:03:27 +0000
Message-ID: <120265.c825184085@nixpkgs.nixlore.dev>
In-Reply-To: <120265@nixpkgs.nixlore.dev>
References: <120265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120265#issuecomment-825184085
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120265` at 70d6e01f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- virt-manager

  1 suggestion:

- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/virtualization/virt-manager/default.nix:4:30:
```
  |
4 | , gsettings-desktop-schemas, glib, libosinfo, gnome3
  |                              ^
```
--------

Result of `nixpkgs-review pr 120265` at 70d6e01f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- virt-manager

  1 suggestion:

- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/virtualization/virt-manager/default.nix:4:30:
```
  |
4 | , gsettings-desktop-schemas, glib, libosinfo, gnome3
  |                              ^
```
