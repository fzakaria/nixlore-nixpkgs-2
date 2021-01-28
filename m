From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages: init xenstore, xenstore_transport, vchan, tls-mirage, conduit-mirage and cohttp-mirage
Date: Thu, 28 Jan 2021 20:39:57 +0000
Message-ID: <109621.rc566392389@nixpkgs.nixlore.dev>
In-Reply-To: <109621.patch.4f4fba045c5e@nixpkgs.nixlore.dev>
References: <109621@nixpkgs.nixlore.dev> <109621.patch.4f4fba045c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109621#discussion_r566392389
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xenstore_transport/default.nix b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xapi-project";
> +    repo = "ocaml-xenstore-clients";
> +    rev = "v${version}";
> +    sha256 = "1kxxd9i4qiq98r7sgvl59iq2ni7y6drnv48qj580q5cyiyyc85q3";
> +  };
> +
> +  propagatedBuildInputs = [ xenstore lwt ];

@sternenseemann this is missing a dependency on stdlib-shims
