From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trimmomatic: init at 0.39
Date: Thu, 07 Sep 2023 23:30:17 +0000
Message-ID: <253909.rc1319206465@nixpkgs.nixlore.dev>
In-Reply-To: <253909.patch.f0a5d546dd03@nixpkgs.nixlore.dev>
References: <253909@nixpkgs.nixlore.dev> <253909.patch.f0a5d546dd03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253909#discussion_r1319206465
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trimmomatic/default.nix b/pkgs/applications/science/biology/trimmomatic/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-u+ubmacwPy/vsEi0YQCv0fTnVDesQvqeQDEwCbS8M6I=";
> +  };
> +
> +  nativeBuildInputs = [ jdk8_headless ant makeWrapper ];
> +
> +  buildPhase = "ant";
> +
> +  installPhase = ''

Same decoration here
