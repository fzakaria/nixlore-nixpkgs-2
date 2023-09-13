From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.terser: use buildNpmPackage
Date: Wed, 13 Sep 2023 03:15:03 +0000
Message-ID: <252499.rc1323882191@nixpkgs.nixlore.dev>
In-Reply-To: <252499.rc1320666094@nixpkgs.nixlore.dev>
References: <252499@nixpkgs.nixlore.dev> <252499.rc1320666094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252499#discussion_r1323882191
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terser/default.nix b/pkgs/development/tools/misc/terser/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  npmDepsHash = "sha256-M7LGXoZFBQrXpkiofnam7tgFkk6+N7ckPxTcwAAuqxU=";
> +
> +  meta = with lib; {
> +    description = "JavaScript parser, mangler and compressor toolkit for ES6+";
> +    homepage = "https://terser.org";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ talyz ];

https://github.com/NixOS/nixpkgs/pull/129668
