From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: Init ppx_cstubs at 0.6.1.1, add ppxlib 0.22.0, add ppx_deriving 5.2.1
Date: Sun, 07 Mar 2021 01:04:40 +0000
Message-ID: <115291.rc588953610@nixpkgs.nixlore.dev>
In-Reply-To: <115291.patch.29a1c4c68f91@nixpkgs.nixlore.dev>
References: <115291@nixpkgs.nixlore.dev> <115291.patch.29a1c4c68f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115291#discussion_r588953610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_cstubs/default.nix b/pkgs/development/ocaml-modules/ppx_cstubs/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib;
> +    {
> +      homepage = "https://github.com/fdopen/ppx_cstubs";
> +      description = "Preprocessor for easier stub generation with ocaml-ctypes";
> +      license = licenses.mit;
> +      maintainers = [ maintainers.osener ];
> +    };

```suggestion
  meta = with lib; {
    homepage = "https://github.com/fdopen/ppx_cstubs";
    description = "Preprocessor for easier stub generation with ocaml-ctypes";
    license = licenses.mit;
    maintainers = [ maintainers.osener ];
  };
```
