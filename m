From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages: init xenstore, xenstore_transport, vchan, tls-mirage, conduit-mirage and cohttp-mirage
Date: Sat, 23 Jan 2021 19:56:10 +0000
Message-ID: <109621.rc563192474@nixpkgs.nixlore.dev>
In-Reply-To: <109621.patch.564d16d0a2d3@nixpkgs.nixlore.dev>
References: <109621@nixpkgs.nixlore.dev> <109621.patch.564d16d0a2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109621#discussion_r563192474
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/vchan/default.nix b/pkgs/development/ocaml-modules/vchan/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/mirage/ocaml-vchan/releases/download/v${version}/vchan-v${version}.tbz";
> +    sha256 = "7a6cc89ff8ba7144d6cef3f36722f40deedb3cefff0f7be1b2f3b7b2a2b41747";
> +  };
> +
> +  nativeBuildInputs = [
> +    ppx_sexp_conv

This one should be propagated.
