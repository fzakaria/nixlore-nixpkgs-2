From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Fri, 10 Mar 2023 10:30:51 +0000
Message-ID: <215728.rc1132207073@nixpkgs.nixlore.dev>
In-Reply-To: <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1132207073
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    hash = "sha256-vJtbDDjt2t/6TH0k3i287yGZRd1+qbw20F8D8CFgb3c=";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "geogram";
> +  version = "1.8.3";
> +
> +  src = fetchurl {

is there a reason you did not use `fetchFromGitHub` here?
