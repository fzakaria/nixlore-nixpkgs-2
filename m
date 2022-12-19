From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Mon, 19 Dec 2022 22:32:56 +0000
Message-ID: <206915.rc1052696315@nixpkgs.nixlore.dev>
In-Reply-To: <206915.rc1052637027@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.rc1052637027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1052696315
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/get-env.sh.nix b/pkgs/stdenv/generic/get-env.sh.nix
> @@ -0,0 +1,136 @@
> +builtins.toFile "get-env.sh" ''

The formatting is just right here to get the exact same hash that `nix develop` produces. I tried moving it out but ran into hash mismatches, so just left it as is.
