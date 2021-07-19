From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Mon, 19 Jul 2021 04:50:52 +0000
Message-ID: <130441.rc671984808@nixpkgs.nixlore.dev>
In-Reply-To: <130441.rc671818968@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.rc671818968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r671984808
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -301,28 +381,24 @@ let
>            ];
>          };
>          constituents = [

Ah, good catch.  I fixed this in fb722f4.
