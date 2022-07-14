From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: override pkg-config variables in a setup hook
Date: Thu, 14 Jul 2022 01:02:48 +0000
Message-ID: <181413.c1183835565@nixpkgs.nixlore.dev>
In-Reply-To: <181413@nixpkgs.nixlore.dev>
References: <181413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181413#issuecomment-1183835565
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now `.#pkgsCross.aarch64-multiplatform.buildPackages.librsvg` is broken

```
librsvg> /nix/store/6yczc5iikg0rj5cx42hvssls63dyikp9-gobject-introspection-1.72.0-dev/share/gobject-introspection-1.0/Makefile.introspection:43: *** Need to define INTROSPECTION_SCANNER.  Stop.
```
