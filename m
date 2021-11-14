From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bistro: unstable-2021-07-13 -> unstable-2021-11-13
Date: Sun, 14 Nov 2021 12:08:51 +0000
Message-ID: <145842.rc748844986@nixpkgs.nixlore.dev>
In-Reply-To: <145842.patch.e59706b5d619@nixpkgs.nixlore.dev>
References: <145842@nixpkgs.nixlore.dev> <145842.patch.e59706b5d619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145842#discussion_r748844986
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
> @@ -15,25 +16,28 @@
> [...]
>    propagatedBuildInputs = [
> -    base64 bos core lwt_react ocamlgraph ppx_sexp_conv rresult sexplib tyxml
> +    base64
> +    bos
> +    core
> +    lwt_react
> +    ocamlgraph
> +    ppxlib

Why this change? I think `ppxlib` should not be propagated.
