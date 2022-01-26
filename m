From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Wed, 26 Jan 2022 06:22:28 +0000
Message-ID: <156808.rc792340758@nixpkgs.nixlore.dev>
In-Reply-To: <156808.patch.236bab3f1fbb@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev> <156808.patch.236bab3f1fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#discussion_r792340758
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
> @@ -22,15 +22,19 @@ buildPythonPackage rec {
>      sha256 = "1q8cxc42a5xais2ll1l238cnn3l7w28savhgiz0lg01ilz2ysbli";
>    };
>  
> +  patchPhase = ''

postPatch
