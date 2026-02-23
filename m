From: "stikonas" <stikonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Mon, 23 Feb 2026 22:05:11 +0000
Message-ID: <123095.c3947584414@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-3947584414
X-GitHub-Login: stikonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact `x86_64-linux` bootstrap is probably not native but runs beginning of bootstrap using 32-bit bootstrap and then cross-compiles it to 64-bits. 64-bit bootstrap from hex0 is at best in development but definitely nothing released.
