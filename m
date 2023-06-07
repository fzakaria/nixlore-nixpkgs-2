From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.memtrace: init at 0.2.2
Date: Wed, 07 Jun 2023 08:57:53 +0000
Message-ID: <236273.rc1221199014@nixpkgs.nixlore.dev>
In-Reply-To: <236273.rc1221153019@nixpkgs.nixlore.dev>
References: <236273@nixpkgs.nixlore.dev> <236273.rc1221153019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236273#discussion_r1221199014
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/memtrace/default.nix b/pkgs/development/ocaml-modules/memtrace/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "janestreet";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-y/Xz04CMFfRIzrDzGot16zEQsBMNc4J5s/q0VERcj04=";
> +  };
> +
> +  duneVersion = "3";

Out of curiosity: why remove `duneVersion`?
