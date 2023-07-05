From: "szucsitg" <szucsitg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 13:25:55 +0000
Message-ID: <241689.rc1253108468@nixpkgs.nixlore.dev>
In-Reply-To: <241689.rc1253089495@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.rc1253089495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253108468
X-GitHub-Login: szucsitg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +    zendExtension = false;
> +
> +    meta = with lib; {
> +      changelog = "https://github.com/DomBlack/php-scrypt/releases/tag/${version}";
> +      description = "Provides a wrapper to Colin Percival's scrypt implementation";
> +      maintainers = teams.php.members ++ [ maintainers.szucsitg ] ;
> +    };

fixed
