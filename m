From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson bug: initrd currently doesn't build, blocking channels
Date: Tue, 11 Aug 2020 11:54:48 +0000
Message-ID: <95163.c671900522@nixpkgs.nixlore.dev>
In-Reply-To: <95163@nixpkgs.nixlore.dev>
References: <95163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95163#issuecomment-671900522
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With meson’s new support for rpath preservation, we patch it to keep everything that is passed in `NIX_LDFLAGS`:

https://github.com/NixOS/nixpkgs/blob/084d5c0b8c1ca63330538e26a5a7870b5e2f8862/pkgs/development/tools/build-managers/meson/fix-rpath.patch
