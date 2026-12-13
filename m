From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: pack relative ELF relocations
Date: Sun, 13 Dec 2026 23:46:19 +0000
Message-ID: <567850.c7682853575@nixpkgs.nixlore.dev>
In-Reply-To: <567850@nixpkgs.nixlore.dev>
References: <567850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567850#issuecomment-7682853575
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need to wait for https://github.com/NixOS/nixpkgs/pull/597660, as `ld.gold` doesn't support the option.

There needs to be a way to disable this, though adding `-z nopack-relative-relocs` to the linker flags will properly disable this on non-gold linkers.
