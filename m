From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dbf: init at 1.1.0
Date: Wed, 05 Jan 2022 11:34:18 +0000
Message-ID: <153488.rc778750131@nixpkgs.nixlore.dev>
In-Reply-To: <153488.patch.1e2882510906@nixpkgs.nixlore.dev>
References: <153488@nixpkgs.nixlore.dev> <153488.patch.1e2882510906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153488#discussion_r778750131
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dbf/default.nix b/pkgs/development/ocaml-modules/dbf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pveber";
> +    repo = "dbf";
> +    rev = "${version}";
> +    sha256 = "sha256-h1K5YDLbXGEJi/quKXvSR0gZ+WkBzut7AsVFv+Bm8/g=";
> +  };
> +
> +  propagatedBuildInputs = [ ppx_cstruct rresult cstruct-unix core_kernel ];

I think that `ppx_cstruct` need not be propagated.
