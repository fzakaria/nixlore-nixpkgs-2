From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ppx_deriving_yaml: init at 0.1.0
Date: Mon, 27 Sep 2021 21:47:42 +0000
Message-ID: <139635.rc717069794@nixpkgs.nixlore.dev>
In-Reply-To: <139635.patch.566fe6994ff1@nixpkgs.nixlore.dev>
References: <139635@nixpkgs.nixlore.dev> <139635.patch.566fe6994ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139635#discussion_r717069794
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

You can use `fetchurl` and download the source from there: https://github.com/patricoferris/ppx_deriving_yaml/releases/download/v0.1.0/ppx_deriving_yaml-v0.1.0.tbz

The released artifact prepared by the authors in particular includes correct version information.
