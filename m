From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.prettym:_0.0.2_=E2=86=92_0.0.3?=
Date: Sun, 26 Feb 2023 09:10:06 +0000
Message-ID: <218175.rc1118047110@nixpkgs.nixlore.dev>
In-Reply-To: <218175.rc1117926225@nixpkgs.nixlore.dev>
References: <218175@nixpkgs.nixlore.dev> <218175.rc1117926225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218175#discussion_r1118047110
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/prettym/default.nix b/pkgs/development/ocaml-modules/prettym/default.nix
> @@ -14,17 +13,16 @@
> [...]
> +  src = fetchurl {
>      url = "https://github.com/dinosaure/prettym/releases/download/${version}/prettym-${version}.tbz";
> -    sha256 = "03x7jh62mvzc6x2d8xsy456qa6iphw72zm7jmqrakpmsy6zcf2lb";
> +    hash = "sha256-kXDxoRref02YpYSlvlK7a5FBX5ccbnWJQzG0axi5jwk=";
>    };
>  
> -  useDune2 = true;
> +  duneVersion = "3";

Done.
