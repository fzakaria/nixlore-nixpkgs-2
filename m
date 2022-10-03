From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-lsp: init 0.3.0
Date: Mon, 03 Oct 2022 21:12:29 +0000
Message-ID: <193187.rc986232988@nixpkgs.nixlore.dev>
In-Reply-To: <193187.patch.43d8a46d853a@nixpkgs.nixlore.dev>
References: <193187@nixpkgs.nixlore.dev> <193187.patch.43d8a46d853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193187#discussion_r986232988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/slint-lsp/default.nix b/pkgs/development/tools/misc/slint-lsp/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sha256 = "sha256-dZYkiYrotW8td5dxnPSvDzkWf+xV4ceISVLRZx2goXo=";
> +  };
> +
> +  cargoSha256 = "sha256-9zbA9JXfLdosCU6gVsrsAyiyX8Qh6x5wMw1W4QKqbp4=";
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = rpathLibs ++ [ libxcb.dev fontconfig ]
> +    ++ lib.optionals stdenv.isDarwin [

Isn't fontconfig only required in nativeBuildInputs?
