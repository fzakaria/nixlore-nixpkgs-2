From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrap: init at 0.3.1
Date: Wed, 12 May 2021 21:05:16 +0000
Message-ID: <121563.rc631401725@nixpkgs.nixlore.dev>
In-Reply-To: <121563.rc631200448@nixpkgs.nixlore.dev>
References: <121563@nixpkgs.nixlore.dev> <121563.rc631200448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121563#discussion_r631401725
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/wrap/default.nix b/pkgs/tools/text/wrap/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Wraparound";
> +    repo = "wrap";
> +    rev = "384845d1e77207d32c3b3e74694cf26e46cc363d";
> +    sha256 = "15dmrm5zcs7yp9lvq630x22ra33yy3rnrbjrh3rzc9nwsyln1prl";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

Changed.
