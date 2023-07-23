From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dbt: init at 1.5.3
Date: Sun, 23 Jul 2023 03:21:53 +0000
Message-ID: <243415.rc1271374527@nixpkgs.nixlore.dev>
In-Reply-To: <243415.rc1271332047@nixpkgs.nixlore.dev>
References: <243415@nixpkgs.nixlore.dev> <243415.rc1271332047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243415#discussion_r1271374527
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-extractor/default.nix b/pkgs/development/python-modules/dbt-extractor/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ];
> +
> +  # no python tests exist
> +  dontUseSetuptoolsCheck = true;

Good call.
