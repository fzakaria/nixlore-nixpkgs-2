From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 01 Feb 2021 19:19:27 +0000
Message-ID: <107268.rc568077718@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.947ccc54ae22@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.947ccc54ae22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r568077718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maeparser/default.nix b/pkgs/development/libraries/maeparser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ boost zlib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "maestro file parser";
> +    maintainers = [ maintainers.rmcgibbo ];
> +    platforms = with platforms; linux ++ darwin;

```suggestion
```
