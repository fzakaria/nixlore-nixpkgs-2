From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: init at 0.103.0
Date: Wed, 06 Jul 2022 08:50:27 +0000
Message-ID: <179335.rc914585904@nixpkgs.nixlore.dev>
In-Reply-To: <179335.patch.6fcf2f68e2c9@nixpkgs.nixlore.dev>
References: <179335@nixpkgs.nixlore.dev> <179335.patch.6fcf2f68e2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179335#discussion_r914585904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/common.nix b/pkgs/tools/security/semgrep/common.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "semgrep-interfaces";
> +    rev = "a64a45034ea428ecbe9da6bd849a4f1cfd23cdd2";
> +    sha256 = "sha256-eatuyA5xyfZVHCmHvZIzQK2c5eEWUEZd9LumJQtk8+s=";
> +  };
> +
> +  # fetch pre-built semgrep-core since the ocaml build is complex and relies on
> +  # the opam package manager at some point
> +  coreRelease = fetchzip {

Then source provenance should be set accordingly.
