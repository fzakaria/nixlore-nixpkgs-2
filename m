From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mathematica: 13.1.0 -> 13.2.0
Date: Sun, 25 Dec 2022 15:04:35 +0000
Message-ID: <207697.rc1056965446@nixpkgs.nixlore.dev>
In-Reply-To: <207697.patch.d6a592c02e4b@nixpkgs.nixlore.dev>
References: <207697@nixpkgs.nixlore.dev> <207697.patch.d6a592c02e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207697#discussion_r1056965446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
> @@ -1,6 +1,22 @@
> [...]
> +  }
> +  {
> +    version = "13.2.0";
> +    lang = "en";
> +    language = "English";
> +    sha256 = "sha256-YRUvl2H9SwpwDZx04ugd7ZnK5G+t88bzAObXsGGVhk0=";
> +    installer = "Mathematica_13.2.0_BNDL_LINUX.sh";
> +    webdoc = false;

Maybe we can parse the `installer` and figure out whether documentation is included or not?
