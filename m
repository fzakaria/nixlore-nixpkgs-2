From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 17:45:30 +0000
Message-ID: <212282.c1404000822@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#issuecomment-1404000822
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both ways of testing are independent, have different goals despite their similarity, and that we should eventually do both.
 - test the package set `pkgs.defaultPkgConfig.nix-expr` refers to a package that exposes `nix-expr.pc`
 - test a package `let foolib = zlib.overrideAttrs xyz; in foolib` exposes `zlib.pc`.

There's overlap in part of the implementation, but they are different subjects.
