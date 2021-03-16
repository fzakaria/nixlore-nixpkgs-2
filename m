From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Tue, 16 Mar 2021 19:53:24 +0000
Message-ID: <116302.rc595495109@nixpkgs.nixlore.dev>
In-Reply-To: <116302.rc594779180@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.rc594779180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r595495109
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.5.6";
> +  useDune2 = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/aantron/luv/releases/download/${version}/luv-${version}.tar.gz";
> +    sha256 = "119nv250fsadvrs94nwzk7qvlwr0kvcpkbwcmfkh13byg8nhkn1m";
> +  };
> +

It’s in `PATH`, so not necessary.
