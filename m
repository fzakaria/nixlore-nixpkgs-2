From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Sun, 09 Oct 2022 08:23:14 +0000
Message-ID: <188389.rc990754283@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.a9ff67e57bf4@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.a9ff67e57bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r990754283
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/decompress/default.nix b/pkgs/development/ocaml-modules/decompress/default.nix
> @@ -1,24 +1,22 @@
> [...]
> -  version = "1.4.2";
>    pname = "decompress";
> +  version = "1.5.1";
>  
> -  minimumOCamlVersion = "4.07";
> -
> -  useDune2 = true;
> +  minimalOCamlVersion = "4.07";

```suggestion
  minimalOCamlVersion = "4.08";
```
