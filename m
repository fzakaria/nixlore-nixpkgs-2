From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 01 Feb 2021 19:20:16 +0000
Message-ID: <107268.rc568078212@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.4bbdff14c89a@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.4bbdff14c89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r568078212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/coordgenlibs/default.nix b/pkgs/development/libraries/coordgenlibs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ boost zlib maeparser ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Schrodinger-developed 2D Coordinate Generation";
> +    maintainers = [ maintainers.rmcgibbo ];
> +    platforms = with platforms; linux ++ darwin;

```suggestion
```
