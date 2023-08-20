From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: autocommit updates
Date: Sun, 20 Aug 2023 19:38:33 +0000
Message-ID: <247240.rc1299425762@nixpkgs.nixlore.dev>
In-Reply-To: <247240.rc1287755066@nixpkgs.nixlore.dev>
References: <247240@nixpkgs.nixlore.dev> <247240.rc1287755066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247240#discussion_r1299425762
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
> @@ -101,6 +105,27 @@ def update_products(products):
> [...]
>  
> +if len(toVersions) == 0:
> +    # No Updates found
> +    sys.exit(0)
> +
> +if len(toVersions) == 1:
> +    commitMessage = ""
> +else:

Ah I missed that it does multiple versions at once, yeah you are right.
