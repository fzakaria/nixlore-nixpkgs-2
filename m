From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Fri, 27 Aug 2021 09:03:36 +0000
Message-ID: <134657.rc697277385@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.2cf8eca5e0b6@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.2cf8eca5e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r697277385
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rfc7748/default.nix b/pkgs/development/ocaml-modules/rfc7748/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "ocaml-rfc7748";
> +    rev = "v${version}";
> +    sha256 = "sha256-mgZooyfxrKBVQFn01B8PULmFUW9Zq5HJfgHCSJSkJo4=";
> +  };
> +
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.03";

Build fails with OCaml 4.04.
