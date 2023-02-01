From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-r: 0.4.0 -> 0.6.0
Date: Wed, 01 Feb 2023 09:13:13 +0000
Message-ID: <213545.rc1092947154@nixpkgs.nixlore.dev>
In-Reply-To: <213545.patch.d966f15a423d@nixpkgs.nixlore.dev>
References: <213545@nixpkgs.nixlore.dev> <213545.patch.d966f15a423d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213545#discussion_r1092947154
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-r/default.nix b/pkgs/development/ocaml-modules/ocaml-r/default.nix
> @@ -1,44 +1,37 @@
> [...]
>    pname = "ocaml-r";
> -  version = "0.4.0";
> +  version = "0.6.0";
>  
> -  useDune2 = true;
> +  duneVersion = "3";
>  
>    minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
