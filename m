From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flasm: init at 1.64
Date: Tue, 27 Oct 2020 09:22:00 +0000
Message-ID: <101828.rc512530500@nixpkgs.nixlore.dev>
In-Reply-To: <101828.patch.17f8726ee2a3@nixpkgs.nixlore.dev>
References: <101828@nixpkgs.nixlore.dev> <101828.patch.17f8726ee2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101828#discussion_r512530500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flasm/default.nix b/pkgs/development/compilers/flasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip bison flex gperf ];
> +
> +  buildInputs = [ zlib ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv flasm $out/bin

Maybe use install ehre.
