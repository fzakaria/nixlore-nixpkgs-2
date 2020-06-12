From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.js_of_ocaml_2: remove at 2.7 & 2.8.4
Date: Fri, 12 Jun 2020 15:43:10 +0000
Message-ID: <90133.rc439496603@nixpkgs.nixlore.dev>
In-Reply-To: <90133.patch.0a3c5f9cbfe3@nixpkgs.nixlore.dev>
References: <90133@nixpkgs.nixlore.dev> <90133.patch.0a3c5f9cbfe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90133#discussion_r439496603
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -401,15 +401,7 @@ let
> [...]
> -    then callPackage ../development/tools/ocaml/js_of_ocaml/3.0.nix { }
> -    else js_of_ocaml_2;
> -
> -    js_of_ocaml_2 = callPackage ../development/tools/ocaml/js_of_ocaml {
> -      base64 = base64_2;
> -      lwt = lwt2;
> -    };
> +    js_of_ocaml = callPackage ../development/tools/ocaml/js_of_ocaml/3.0.nix { };

According to Nixpkgs convention, shouldn't the filename be changed from `3.0.nix` to `default.nix`?
