From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gef: init at 2022.01
Date: Sun, 20 Mar 2022 17:49:33 +0000
Message-ID: <164985.rc830650864@nixpkgs.nixlore.dev>
In-Reply-To: <164985.patch.2cd15bbbedba@nixpkgs.nixlore.dev>
References: <164985@nixpkgs.nixlore.dev> <164985.patch.2cd15bbbedba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164985#discussion_r830650864
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gef/default.nix b/pkgs/development/tools/misc/gef/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    capstone
> +    ropper
> +  ];
> +
> +in stdenv.mkDerivation rec {
> +  pname = "gef";
> +  version = "2022.01";
> +  format = "other";

Is this needed given that this isn't a `buildPython*` derivation?
