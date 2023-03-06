From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto: 0.10.7 -> 0.11.0
Date: Mon, 06 Mar 2023 13:25:18 +0000
Message-ID: <219188.rc1126410770@nixpkgs.nixlore.dev>
In-Reply-To: <219188.patch.2e0b13ae0806@nixpkgs.nixlore.dev>
References: <219188@nixpkgs.nixlore.dev> <219188.patch.2e0b13ae0806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219188#discussion_r1126410770
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-lwt.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-lwt.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  doCheck = true;
> +
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ mirage-crypto mirage-crypto-rng duration logs mtime ocaml_lwt ];
> +
> +  strictDeps = true;
> +

```suggestion
```

This is not needed (this is the default value, set by `buildDunePackage`).
