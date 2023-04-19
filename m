From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.unisim_archisec: init at 0.0.5
Date: Wed, 19 Apr 2023 21:15:55 +0000
Message-ID: <227112.rc1171862933@nixpkgs.nixlore.dev>
In-Reply-To: <227112.rc1171792026@nixpkgs.nixlore.dev>
References: <227112@nixpkgs.nixlore.dev> <227112.rc1171792026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227112#discussion_r1171862933
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/unisim_archisec/default.nix b/pkgs/development/ocaml-modules/unisim_archisec/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "binsec";
> +    repo = "unisim_archisec";
> +    rev = "${version}";
> +    hash = "sha256-ngOSpqQXegN70WxOYXd9p8GmMc9ABVi6RPgas6gy7uk=";
> +  };

Please use `fetchurl` instead.
