From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages: init xenstore, xenstore_transport, vchan, tls-mirage, conduit-mirage and cohttp-mirage
Date: Sat, 23 Jan 2021 19:57:08 +0000
Message-ID: <109621.rc563192555@nixpkgs.nixlore.dev>
In-Reply-To: <109621.patch.564d16d0a2d3@nixpkgs.nixlore.dev>
References: <109621@nixpkgs.nixlore.dev> <109621.patch.564d16d0a2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109621#discussion_r563192555
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/vchan/default.nix b/pkgs/development/ocaml-modules/vchan/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    lwt
> +    cstruct
> +    io-page
> +    mirage-flow
> +    xenstore
> +    xenstore_transport
> +    sexplib
> +    cmdliner

cmdliner is only for tests.
