From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ppx_deriving_yaml: init at 0.1.0
Date: Fri, 01 Oct 2021 19:59:18 +0000
Message-ID: <139635.rc720507727@nixpkgs.nixlore.dev>
In-Reply-To: <139635.rc717069794@nixpkgs.nixlore.dev>
References: <139635@nixpkgs.nixlore.dev> <139635.rc717069794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139635#discussion_r720507727
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  minimumOCamlVersion = "4.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "patricoferris";
> +    repo = "ppx_deriving_yaml";
> +    rev = "v${version}";
> +    sha256 = "1pdxvkm7hd4iikfzndacj2xymmwz8py07lrnyyn7jm1x0619j1qf";
> +  };

As `fetchurl` does not have a `meta.homepage` attribute, you must define it for your derivation.
