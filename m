From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-r: 0.4.0 -> 0.6.0
Date: Mon, 30 Jan 2023 10:41:46 +0000
Message-ID: <213545.rc1090451439@nixpkgs.nixlore.dev>
In-Reply-To: <213545.patch.d966f15a423d@nixpkgs.nixlore.dev>
References: <213545@nixpkgs.nixlore.dev> <213545.patch.d966f15a423d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213545#discussion_r1090451439
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-r/default.nix b/pkgs/development/ocaml-modules/ocaml-r/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  }:
>  
>  buildDunePackage rec {
>    pname = "ocaml-r";
> -  version = "0.4.0";
> +  version = "0.6.0";
>  
>    useDune2 = true;

```suggestion
  duneVersion = "3";
```

(not tested)
