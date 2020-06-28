From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: replace substituteInPlace to patch
Date: Sun, 28 Jun 2020 11:27:41 +0000
Message-ID: <90339.c650737647@nixpkgs.nixlore.dev>
In-Reply-To: <90339@nixpkgs.nixlore.dev>
References: <90339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90339#issuecomment-650737647
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that there are going to be any big changes in build process in versions 7.2.x, 7.3.x and 7.4.x.
In php-8.x we also only need to change `#define CONFIGURE_COMMAND` in `main/build-defs.h.in`, and `ldflags` and `configure_options` in `scripts/php-config.in`. We don't need to patch pkgconfig in php-8.x at all.
To sum it up, it's not necessary to change anything in the patches in the future, or it might be needed very seldom.
