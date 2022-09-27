From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Tue, 27 Sep 2022 20:45:15 +0000
Message-ID: <188389.rc981697308@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.51d939796c74@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.51d939796c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r981697308
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bigstringaf/default.nix b/pkgs/development/ocaml-modules/bigstringaf/default.nix
> @@ -2,26 +2,23 @@
> [...]
>    pname = "bigstringaf";
> -  version = "0.7.0";
> +  version = "0.9.0";
>  
> -  useDune2 = true;
> -
> -  minimumOCamlVersion = "4.03";
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
