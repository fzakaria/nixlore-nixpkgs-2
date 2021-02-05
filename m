From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: init at 0.10.1
Date: Fri, 05 Feb 2021 11:49:02 +0000
Message-ID: <112004.rc570913655@nixpkgs.nixlore.dev>
In-Reply-To: <112004.patch.6aaa89b38da1@nixpkgs.nixlore.dev>
References: <112004@nixpkgs.nixlore.dev> <112004.patch.6aaa89b38da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112004#discussion_r570913655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +   lib.optionals stdenv.isDarwin [ Security ];
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  cargoBuildFlags = ["--all"];
> +
> +  meta = with lib; {
> +    description = "Tremor is an early stage event processing system for unstructured data with rich support for structural pattern matching, filtering and transformation.";

```suggestion
    description = "Early stage event processing system for unstructured data with rich support for structural pattern matching, filtering and transformation";
```
