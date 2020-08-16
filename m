From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwto: init at 0.3.0
Date: Sun, 16 Aug 2020 13:31:56 +0000
Message-ID: <95173.rc471113618@nixpkgs.nixlore.dev>
In-Reply-To: <95173.patch.8b101d805f75@nixpkgs.nixlore.dev>
References: <95173@nixpkgs.nixlore.dev> <95173.patch.8b101d805f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95173#discussion_r471113618
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jwto/default.nix b/pkgs/development/ocaml-modules/jwto/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs =
> +    [ alcotest cryptokit fmt yojson base64 re ppx_deriving ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://github.com/sporto/jwto";
> +    description = "JSON Web Tokens (JWT) for OCaml.";

`meta.description` should not end with a period, as per the [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```suggestion
    description = "JSON Web Tokens (JWT) for OCaml";
```
