From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages: init xenstore, xenstore_transport, vchan, tls-mirage, conduit-mirage and cohttp-mirage
Date: Thu, 28 Jan 2021 21:58:24 +0000
Message-ID: <109621.rc566435180@nixpkgs.nixlore.dev>
In-Reply-To: <109621.rc566392389@nixpkgs.nixlore.dev>
References: <109621@nixpkgs.nixlore.dev> <109621.rc566392389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109621#discussion_r566435180
X-GitHub-Login: sternenseemann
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

On `master` everything builds fine for me with 4.11 as well, can you reproduce it there?
