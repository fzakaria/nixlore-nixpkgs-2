From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Sun, 28 Mar 2021 21:40:29 +0000
Message-ID: <117545.rc602936496@nixpkgs.nixlore.dev>
In-Reply-To: <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602936496
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkg-config glib ];
> +
> +  buildInputs = [ gtk3 ];
> +
> +  cargoSha256 = "1ci139q3dzbgsq0pk2hr351v0h0ql2psvqr92iap63apx3v6kqir";

(After fixing `sha256`)
```
hash mismatch in fixed-output derivation '/nix/store/cszyrkxl3ckn44c9a0dgq917fqwxng3z-tex-match-1.2.0-vendor.tar.gz':
  wanted: sha256:1ci139q3dzbgsq0pk2hr351v0h0ql2psvqr92iap63apx3v6kqir
  got:    sha256:1sm2fd3dhs59rvmfjzrfz0qwqzyc9dllb8ph0wc2x0r3px16c71x
```
```suggestion
  cargoSha256 = "1sm2fd3dhs59rvmfjzrfz0qwqzyc9dllb8ph0wc2x0r3px16c71x";
```
