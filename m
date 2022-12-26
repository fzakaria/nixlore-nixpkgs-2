From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: Switch to Meson
Date: Mon, 26 Dec 2022 19:08:46 +0000
Message-ID: <207316.c1365364552@nixpkgs.nixlore.dev>
In-Reply-To: <207316@nixpkgs.nixlore.dev>
References: <207316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207316#issuecomment-1365364552
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of `vips` hangs for me on macos 10.15 at

```
(installPhase): Running custom install script '/nix/store/n24lfxx6sr6c7053lvrh0zwz35ccv7fp-meson-0.64.1/bin/meson --internal gtkdoc --sourcedir=/private/tmp/nix-build-vips-8.13.3.drv-0/source --builddir=/private/tmp/nix-build-vi...
```
