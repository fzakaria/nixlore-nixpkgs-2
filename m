From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 13:16:26 +0000
Message-ID: <241689.rc1253095739@nixpkgs.nixlore.dev>
In-Reply-To: <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253095739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      rev = revision;
> +      sha256 = "sha256-JUA8Do43Gmtc0ZWJHBtBzSQ+AhE5nGkiRg8gkVF+Cec=";
> +    };
> +
> +    doCheck = true;
> +    checkTarget = "test";
> +
> +    zendExtension = false;

This should be the default, no?

https://github.com/NixOS/nixpkgs/blob/8d80108d6d7b1c938f46a41700861a65c599f4a1/pkgs/development/interpreters/php/generic.nix#L126
