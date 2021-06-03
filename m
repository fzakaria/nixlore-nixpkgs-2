From: "Keij0" <Keij0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.4 -> 2.7.5
Date: Thu, 03 Jun 2021 19:24:52 +0000
Message-ID: <125538.c854119254@nixpkgs.nixlore.dev>
In-Reply-To: <125538@nixpkgs.nixlore.dev>
References: <125538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125538#issuecomment-854119254
X-GitHub-Login: Keij0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It built for me too after killing firefox and all the things I had running on my machine (maybe too much CPU time was consumed and things happened™), but 2.7.5 doesn't fix the issue mentioned in my issue. It seems to occur in the same place, but I can't confirm that until I get the package to build with debug symbols, someone on IRC recommended me to build it like this

`nix-build -E 'with import <nixpkgs> {}; enableDebugging tdesktop'`

but that nix-build command fails like this

`error: anonymous function at /nix/store/idviyxp663y0sn6zprl3bjqjy1lm9mly-nixos-21.05.641.5237039cc1e/nixos/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix:1:1 called with unexpected argument 'stdenv', at /nix/store/idviyxp663y0sn6zprl3bjqjy1lm9mly-nixos-21.05.641.5237039cc1e/nixos/lib/customisation.nix:69:16`

So I can't really confirm my findings with full confidence.
