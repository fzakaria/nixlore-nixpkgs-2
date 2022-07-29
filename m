From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Fri, 29 Jul 2022 18:13:35 +0000
Message-ID: <179607.c1199820797@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-1199820797
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank that's a shame, then that flake.nix is insufficient to reproduce as it also builds against `nixos-unstable`...

Though as Esperanto's not the only utf8 locale without the `.UTF-8` suffix, that `isUnicode` predicate really does seem overly naive.
