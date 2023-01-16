From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Mon, 16 Jan 2023 08:11:07 +0000
Message-ID: <127902.c1383637991@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1383637991
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am new to nix so this could be a silly question.

What version of clang is being used?
The clang port says 11 and I think https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix is using 11 as well.

Ventura Apple clang is Apple clang version 14.0.0 (clang-1400.0.29.202)

So shouldn't we be using clang-14?
