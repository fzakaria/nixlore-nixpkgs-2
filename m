From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Tue, 08 Sep 2020 07:33:39 +0000
Message-ID: <96005.c688679264@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-688679264
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>On second thought the custom compressor from outside nixpkgs can actually be made to work with cross by inspecting the platform from pkgs.stdenv. So I guess my point above is moot.

Or by using `(pkgs: pkgs.callPackage ./my-custom-compressor.nix {})` :)
