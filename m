From: "Quentin-M" <Quentin-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Wed, 05 Jul 2023 05:18:38 +0000
Message-ID: <170286.rc1252549805@nixpkgs.nixlore.dev>
In-Reply-To: <170286.rc1251571177@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.rc1251571177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1252549805
X-GitHub-Login: Quentin-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    jq
> +    oniguruma
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "jzelinskie";
> +    repo = "faq";
> +    rev = "594bb8e15dc4070300f39c168354784988646231";

Unfortunately 0.0.7 does not build out of the box - vendor issues. There is no release after that, but only few commits on top.
