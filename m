From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tezos-*: init at 8.3
Date: Wed, 21 Jul 2021 13:50:33 +0000
Message-ID: <130640.rc673991387@nixpkgs.nixlore.dev>
In-Reply-To: <130640.patch.dad615d09782@nixpkgs.nixlore.dev>
References: <130640@nixpkgs.nixlore.dev> <130640.patch.dad615d09782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130640#discussion_r673991387
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos/lwt-result-stdlib.nix b/pkgs/development/ocaml-modules/tezos/lwt-result-stdlib.nix
> @@ -0,0 +1,34 @@
> [...]
> +  throw "tezos-lwt-result-stdlib-${tezos-stdlib.version} is not available for OCaml > 4.10"
> +else
> +
> +buildDunePackage {
> +  pname = "tezos-lwt-result-stdlib";
> +  inherit (tezos-stdlib) version src useDune2 preBuild doCheck;
> +
> +  #maximumOCamlVersion

What’s the purpose of this comment?
