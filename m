From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.terser: use buildNpmPackage
Date: Sat, 09 Sep 2023 23:37:19 +0000
Message-ID: <252499.rc1320666094@nixpkgs.nixlore.dev>
In-Reply-To: <252499.patch.75c7894435da@nixpkgs.nixlore.dev>
References: <252499@nixpkgs.nixlore.dev> <252499.patch.75c7894435da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252499#discussion_r1320666094
X-GitHub-Login: dotlambda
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

Reference?
