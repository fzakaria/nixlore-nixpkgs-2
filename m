From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic: introduce shellDryRun
Date: Mon, 20 Dec 2021 02:48:03 +0000
Message-ID: <151371.rc772050469@nixpkgs.nixlore.dev>
In-Reply-To: <151371.patch.bad93d0738d7@nixpkgs.nixlore.dev>
References: <151371@nixpkgs.nixlore.dev> <151371.patch.bad93d0738d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151371#discussion_r772050469
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -121,18 +121,18 @@ rec {
>          allowSubstitutes = false;
>        }
>        ''
> -        n=$out${destination}
> -        mkdir -p "$(dirname "$n")"
> +        target=$out${destination}

❤️
