From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scas: init at 0.4.6
Date: Wed, 29 Jul 2020 14:46:07 +0000
Message-ID: <94165.rc462356890@nixpkgs.nixlore.dev>
In-Reply-To: <94165.patch.a05e80920511@nixpkgs.nixlore.dev>
References: <94165@nixpkgs.nixlore.dev> <94165.patch.a05e80920511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94165#discussion_r462356890
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scas/default.nix b/pkgs/development/compilers/scas/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KnightOS";
> +    repo = "scas";
> +    rev = "${version}";
> +    sha256 = "1c6s9nivbwgv0f8n7j73h54ydgqw5dcpq8l752dfrnqg3kv3nn0h";
> +  };
> +  nativeBuildInputs = [ cmake ];
> +  installTargets = [ "install" ];

Is it really needed? "install" is default target.
