From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages: init xenstore, xenstore_transport, vchan, tls-mirage, conduit-mirage and cohttp-mirage
Date: Sun, 24 Jan 2021 13:22:45 +0000
Message-ID: <109621.rc563292041@nixpkgs.nixlore.dev>
In-Reply-To: <109621.patch.6101e06aa1e5@nixpkgs.nixlore.dev>
References: <109621@nixpkgs.nixlore.dev> <109621.patch.6101e06aa1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109621#discussion_r563292041
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conduit/mirage.nix b/pkgs/development/ocaml-modules/conduit/mirage.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    sexplib cstruct mirage-stack mirage-clock mirage-flow
> +    mirage-flow-combinators mirage-random mirage-time
> +    dns-client conduit-lwt vchan xenstore tls tls-mirage
> +    ipaddr ipaddr-sexp
> +  ];
> +}

There is no `meta` attribute. Is this on purpose?
