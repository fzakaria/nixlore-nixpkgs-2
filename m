From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.stringext: 1.4.0 -> 1.6.0
Date: Tue, 29 Jun 2021 09:50:29 +0000
Message-ID: <128598.rc660459354@nixpkgs.nixlore.dev>
In-Reply-To: <128598.patch.b8f078f09679@nixpkgs.nixlore.dev>
References: <128598@nixpkgs.nixlore.dev> <128598.patch.b8f078f09679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128598#discussion_r660459354
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stringext/default.nix b/pkgs/development/ocaml-modules/stringext/default.nix
> @@ -1,28 +1,21 @@
> [...]
> -let version = "1.4.3"; in
> +let version = "1.6.0"; in
>  
> -stdenv.mkDerivation {
> -  name = "ocaml${ocaml.version}-stringext-${version}";
> +buildDunePackage {
> +  pname = "stringext";
> +  version = version;

```suggestion
  useDune2 = true;
```
