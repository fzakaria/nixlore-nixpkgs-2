From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwto: init at 0.3.0
Date: Mon, 17 Aug 2020 05:18:02 +0000
Message-ID: <95173.rc471236146@nixpkgs.nixlore.dev>
In-Reply-To: <95173.patch.8b101d805f75@nixpkgs.nixlore.dev>
References: <95173@nixpkgs.nixlore.dev> <95173.patch.8b101d805f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95173#discussion_r471236146
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jwto/default.nix b/pkgs/development/ocaml-modules/jwto/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "sporto";
> +    repo = "jwto";
> +    rev = "${version}";
> +    sha256 = "1p799zk8j9c0002xzi2x7ndj1bzqf14744ampcqndrjnsi7mq71s";
> +  };
> +
> +  propagatedBuildInputs =
> +    [ alcotest cryptokit fmt yojson base64 re ppx_deriving ];

The library `alcotest` belongs to `checkInputs` rather than `propagatedBuildInputs`.
