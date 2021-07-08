From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Thu, 08 Jul 2021 17:15:46 +0000
Message-ID: <129669.c876608455@nixpkgs.nixlore.dev>
In-Reply-To: <129669@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#issuecomment-876608455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.cc.isClang` might be better, though practical difference is negligible, I suppose.  On a quick glance, on aarch64-darwin this apparently isn't a problem due to us using a newer clang in there, but there are some other issues anyway, and perhaps it's OK to have it disabled in there even if not necessary.
