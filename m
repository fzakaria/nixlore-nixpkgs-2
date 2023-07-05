From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 13:17:07 +0000
Message-ID: <241689.rc1253096739@nixpkgs.nixlore.dev>
In-Reply-To: <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253096739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  inherit version;
> +
> +    pname = "scrypt";
> +
> +    src = fetchFromGitHub {
> +      owner = "DomBlack";
> +      repo = "php-scrypt";
> +      rev = revision;

Why not just use `version` here?
