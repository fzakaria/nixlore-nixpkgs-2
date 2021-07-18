From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 18 Jul 2021 10:19:25 +0000
Message-ID: <130441.rc671818968@nixpkgs.nixlore.dev>
In-Reply-To: <130441.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r671818968
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -301,28 +381,24 @@ let
>            ];
>          };
>          constituents = [

With `removePlatforms` the need to specify the platforms explicitly should be removed and we could use `accumulateDerivations` again here.
