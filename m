From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: init at 3.2.0
Date: Sun, 17 Sep 2023 16:56:11 +0000
Message-ID: <255574.rc1328117437@nixpkgs.nixlore.dev>
In-Reply-To: <255574.rc1328041786@nixpkgs.nixlore.dev>
References: <255574@nixpkgs.nixlore.dev> <255574.rc1328041786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255574#discussion_r1328117437
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/arrpc/default.nix b/pkgs/applications/networking/instant-messengers/arrpc/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # release: 3.2.0
> +    rev = "9c3e981437b75606c74ef058c67d1a8c083ce49a";
> +    hash = "sha256-tsO58q6tqqXCJLjZmLQGt1VtKsuoqWmh5SlnuDtJafg=";
> +  };
> +
> +  npmDepsHash = "sha256-vxx0w6UjwxIK4cgpivtjNbIgkb4wKG4ijSHdP/FeQZ4=";
> +
> +  buildPhase = ''

Done. I also had to add `dontNpmBuild`.
