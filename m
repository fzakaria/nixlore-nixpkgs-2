From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 14:43:12 +0000
Message-ID: <241689.rc1253219563@nixpkgs.nixlore.dev>
In-Reply-To: <241689.rc1253199265@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.rc1253199265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253219563
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  pname = "scrypt";
> +
> +  src = fetchFromGitHub {
> +    owner = "DomBlack";
> +    repo = "php-scrypt";
> +    rev = version;
> +    sha256 = "sha256-JUA8Do43Gmtc0ZWJHBtBzSQ+AhE5nGkiRg8gkVF+Cec=";

We are slowly moving from `sha256` to `hash` in `nixpkgs`.

That's the reason why I kindly ask contributors to update their code and "think globally, act locally".
