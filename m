From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Sat, 25 Jun 2022 16:48:57 +0000
Message-ID: <179019.rc906702834@nixpkgs.nixlore.dev>
In-Reply-To: <179019.rc906689036@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev> <179019.rc906689036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#discussion_r906702834
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "HaxeFoundation";
> +    repo = "hashlink";
> +    rev = version;
> +    sha256 = "AiUGhTxz4Pkrks4oE+SAuAQPMuC5T2B6jo3Jd3sNrkQ=";
> +  };
> +
> +  buildInputs = [ libpng libjpeg_turbo libvorbis openal SDL2 mbedtls libuv pcre libGL libGLU sqlite ];

`patches` is patchPhase.
`makeFlags` is configurePhase.
